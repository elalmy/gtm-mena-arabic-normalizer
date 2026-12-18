'use strict';
// Run only on trusted repository files. Node vm is a compatibility check, not a security boundary.
const fs = require('node:fs');
const path = require('node:path');
const vm = require('node:vm');
const assert = require('node:assert/strict');
const crypto = require('node:crypto');
const zlib = require('node:zlib');
const root = path.resolve(__dirname, '..');
const read = name => fs.readFileSync(path.join(root, name));
const source = name => read(name).toString().replace(/\r\n/g, '\n');

function validateIcon(uri) {
  const png = read('icon.png');
  assert(png.length < 50000);
  assert.equal(png.subarray(0,8).toString('hex'), '89504e470d0a1a0a');
  assert.equal(uri, 'data:image/png;base64,' + png.toString('base64'));
  assert.deepEqual(Buffer.from(uri.split(',')[1], 'base64'), png);
  const compressed = [];
  let done = false;
  for (let p = 8; p < png.length;) {
    const size = png.readUInt32BE(p);
    const type = png.toString('ascii', p+4, p+8);
    const stop = p+8+size;
    assert.equal(zlib.crc32(png.subarray(p+4, stop)), png.readUInt32BE(stop));
    const body = png.subarray(p+8, stop);
    if (p === 8) {
      assert.equal(type, 'IHDR');
      assert.equal(body.toString('hex'), '00000060000000600802000000'); // RGB, 8-bit, non-interlaced
    }
    if (type === 'IDAT') compressed.push(body);
    if (type === 'IEND') {
      assert.equal(size, 0);
      assert.equal(stop+4, png.length);
      done = true;
    }
    p = stop+4;
  }
  assert(done);
  const rows = zlib.inflateSync(Buffer.concat(compressed), {maxOutputLength: 96*289});
  assert.equal(rows.length, 96*289);
  for (let i=0; i<rows.length; i+=289) assert(rows[i] <= 4);
  console.log('PASS icon.png 96x96, ' + png.length + ' bytes, identical embedded PNG');
}

function scan(code) {
  // Remove comments and quoted values while retaining literal API names in calls.
  const cleaned = code.replace(/\brequire\s*\(\s*(['"])(makeString|makeNumber|getType|Math|Object)\1\s*\)|"(?:\\.|[^"\\])*"|'(?:\\.|[^'\\])*'|\/\/[^\n]*|\/\*[\s\S]*?\*\//g, ' ');
  const forbidden = /\b(?:require|RegExp|new|window|document|globalThis|String|Number|Boolean|parseInt|parseFloat|isNaN|isFinite|Infinity|Set|Map|Promise|async|await|class|try|catch|throw|replaceAll|includes|startsWith|endsWith|entries|values|logToConsole|sendHttpRequest|injectScript|getCookieValues|setCookie|localStorage|copyFromWindow|copyFromDataLayer|queryPermission|sha256|setTimeout|setInterval|eval|Function|constructor|process|console|import|this)\b|\.{3}|\x60|\bfor\s*\([^)]*\bof\b|(?:const|let|var)\s*[\[{]|(?:function\s*\w*\s*|\b)\([^()]*=[^=>][^()]*\)\s*(?:=>|\{)|\/(?!\s*factor\b)/;
  assert.doesNotMatch(cleaned, forbidden);
  assert.doesNotMatch(cleaned, /\b\d+(?:\.\d+)?[eE][+-]?\d+\b/);
  assert.doesNotMatch(cleaned, /\([^()]*=[^()]*\)\s*=>/);
}

// Accept GTM's block-scalar scenarios and reject unrecognized YAML instead of skipping tests.
function parseTests(yaml) {
  const parts = yaml.replace(/^setup: (?:''|"")\s*$/gm,'').trim().split(/^- name: /m);
  assert.equal(parts.shift().trim(), 'scenarios:');
  assert(parts.length >= 25);
  return parts.map(part => {
    const [name, header, ...lines] = part.trimEnd().split('\n');
    assert.match(header, /^  code: \|[-+]?$/);
    assert(lines.every(line => !line || line.startsWith('    ')));
    return {name, code: lines.map(line => line.slice(4)).join('\n')};
  });
}

function run() {
  assert(fs.readdirSync(root).includes('LICENSE'));
  const license = source('LICENSE');
  assert.match(license, /^\s*Apache License\s+Version 2\.0, January 2004/);
  assert.equal(crypto.createHash('sha256').update(license).digest('hex'),
    'cfc7749b96f63bd31c3c42b5c471bf756814053e847c10f3eb003417bc523d30');
  assert.match(source('metadata.yaml').trim(), /^homepage: "https:\/\/ahmed-abdelhamed\.com\/"\ndocumentation: "https:\/\/ahmed-abdelhamed\.com\/en\/gtm-arabic-normalizer\/"\nversions:\n(?:  - sha: "(?:REPLACE_WITH_FULL_40_CHAR_COMMIT_SHA_OF_TEMPLATE_TPL|[a-f0-9]{40})"\n    changeNotes: .+(?:\n|$))+$/);
  console.log('PASS Apache 2.0 license and metadata structure');
  const parts = source('template.tpl').split(/^___([A-Z_]+)___$/m);
  assert.deepEqual(parts.filter((_,i)=>i%2), ['TERMS_OF_SERVICE','INFO','TEMPLATE_PARAMETERS','SANDBOXED_JS_FOR_WEB_TEMPLATE','WEB_PERMISSIONS','TESTS','NOTES']);
  const info = JSON.parse(parts[4]);
  assert.equal(info.type, 'MACRO');
  assert.deepEqual(info.containerContexts, ['WEB']);
  assert.deepEqual(info.categories, ['UTILITY','CONVERSIONS','ANALYTICS']);
  assert(info.description.length <= 200);
  validateIcon(info.brand.thumbnail);
  const params = JSON.parse(parts[6]);
  assert.equal(params.length,19);
  assert.equal(new Set(params.map(p=>p.name)).size,19);
  for (const [i, field] of params.entries()) {
    if (i < 3) continue;
    const mode = i < 6 ? 'price' : i < 10 ? 'phone' : 'text';
    assert.deepEqual(field.enablingConditions, [{type:'EQUALS', paramName:'mode', paramValue:mode}], field.name);
  }
  assert.deepEqual(JSON.parse(parts[10]), []);
  console.log('PASS 7 sections, 19 parameters, 0 web permissions');
  const code = parts[8];
  const tests = parseTests(parts[12]);
  const sha = source('metadata.yaml').match(/- sha: "([^"]+)"/)[1];
  if (/^[a-f0-9]{40}$/.test(sha)) {
    const released = require('node:child_process').execFileSync('git', ['show',sha+':template.tpl'], {cwd:root, encoding:'utf8'});
    assert(released.replace(/\r\n/g,'\n') === source('template.tpl'), 'Template differs from the newest metadata commit');
  }
  scan(code);
  tests.forEach(test => scan(test.code));
  // Build mocks inside each isolated realm. Only data and require enter the variable function.
  const harness = [
    'const runCode = (function(variable){',
    'const {isArray}=Array, {hasOwn}=Object;',
    'const apis = Object.freeze({makeString:String, makeNumber:Number,',
    'getType:v=>v===null?"null":isArray(v)?"array":typeof v,',
    'Math:Object.freeze({abs:Math.abs,round:Math.round,pow:Math.pow}),Object:Object.freeze({keys:Object.keys})});',
    'const load = key=>{if(!hasOwn(apis,key)) throw key; return apis[key]};',
    'return input => variable(input,load);})(function(data,require){"use strict";',code,'});',
    'const assertThat = ((Error,JSON)=>{',
    'let checks=0;',
    'function check(x){function eq(y){checks++; if(x!==y)throw Error(JSON.stringify(x)+" expected "+JSON.stringify(y))}',
    'return {isEqualTo:eq,isUndefined:()=>eq(undefined)}}',
    'check.count=()=>checks;return check;})(Error,JSON);',
    '(g=>{for(const k of Object.getOwnPropertyNames(g)) delete g[k]})(globalThis);'
  ].join('\n');
  let passed = 0;
  for (const test of tests) {
    try {
      const script = new vm.Script(harness+'\n'+test.code+'\nassertThat.count();', {filename:test.name});
      assert(script.runInNewContext(Object.create(null), {timeout:1000,contextCodeGeneration:{strings:false,wasm:false}})>0);
      passed++;
    } catch (error) {
      console.error('FAIL',test.name,error.message);
    }
  }
  console.log(passed+'/'+tests.length+' tests passed, '+(tests.length-passed)+' failed');
  if (passed !== tests.length) process.exitCode = 1;
  else console.log('PASS 0 syntax or banned-API warnings');
}
try { run(); } catch (e) { console.error(e.message.slice(0,400)); process.exitCode=1; }
