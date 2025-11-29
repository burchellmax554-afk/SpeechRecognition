This project implements a simple speech-recognition tool in MATLAB using cross-correlation to match a spoken test word against a set of user-recorded 
template words. The system uses two scripts that work together: TemplateRecorder.m for capturing and normalizing template audio, and SpeechRecognition.m 
for recognizing an unknown spoken input. The TemplateRecorder script guides the user through recording five words, automatically saving each as a clean 
WAV file that becomes the template database. The SpeechRecognition script then records a new test word, computes cross-correlation between the test signal
and each of the template signals, and identifies the word producing the highest correlation peak. Together, the two scripts provide a complete 
demonstration of template-based audio recognition using fundamental signal-processing techniques.

Most of the original code for this project was lost, requiring the system to be reconstructed from surviving report snippets, lab instructions, and the 
expected behavior of the original assignment. The rebuilt implementation stays faithful to the structure and intent of the original project while 
improving clarity, modularity, and usability.
