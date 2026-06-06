int startFrame = 0;
float currentRecord = 0;
float bestRecord = -1;

void startTimer() {
  startFrame = frameCount;
}

float getElapsed() {
  return (frameCount - startFrame) / 60.0;
}

void saveRecord() {
  currentRecord = getElapsed();
  if (bestRecord < 0 || currentRecord < bestRecord) {
    bestRecord = currentRecord;
  }
}
