import { execSync } from 'child_process';
import { join } from 'path';

const scriptName = process.argv[2];
if (!scriptName) {
  console.error('请指定要执行的脚本名称');
  process.exit(1);
}

const isWindows = process.platform === 'win32';
const scriptExt = isWindows ? '.bat' : '.sh';
const scriptPath = join(import.meta.dirname, scriptName + scriptExt);

try {
  execSync(scriptPath, { stdio: 'inherit' });
} catch (error) {
  console.error(`执行脚本 ${scriptPath} 失败:`, error.message);
  process.exit(error.status || 1);
}
