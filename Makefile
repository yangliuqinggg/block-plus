all:
 	clang -dylib -fobj-arc -framework UIKit -framework Foundation block_plus.mm -o block_plus.dylib

clean:
	rm -f block_plus.dylib
