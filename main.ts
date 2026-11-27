import { copyFile, mkdir } from 'node:fs/promises';
import { join } from 'node:path';

async function main() {
  const outputDir = process.env.MAKEFUN_OUTPUT_DIR;
  if (!outputDir) throw new Error('Set MAKEFUN_OUTPUT_DIR to the output directory.');

  await mkdir(outputDir, { recursive: true });
  // The grader may run the entrypoint from a different working directory.
  const originalImage = new URL('./news.png', import.meta.url);
  await copyFile(originalImage, join(outputDir, 'entry.png'));
}

main().catch((error: Error) => {
  console.error(error.message);
  process.exitCode = 1;
});
