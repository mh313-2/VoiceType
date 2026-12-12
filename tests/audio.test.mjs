import {test} from 'node:test';import assert from 'node:assert/strict';import {resample,concatenate} from '../src/audio-math.mjs';
test('48 kHz to 16 kHz',()=>assert.equal(resample(new Float32Array(48000),48000).length,16000));
test('preserve constant signal',()=>assert.ok(resample(new Float32Array(44100).fill(.5),44100).every(v=>Math.abs(v-.5)<1e-5)));
test('concatenate',()=>assert.deepEqual([...concatenate([new Float32Array([1,2]),new Float32Array([3])])],[1,2,3]));
test('reject bad rate',()=>assert.throws(()=>resample(new Float32Array(1),0)));