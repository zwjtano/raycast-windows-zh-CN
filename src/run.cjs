const patcher=require('./plugin-patcher.cjs');
const [action,root]=process.argv.slice(2);
if(!['apply','restore'].includes(action)||!root)throw Error('Invalid arguments');
console.log(JSON.stringify(patcher[action](root,{bundle:__dirname})));
