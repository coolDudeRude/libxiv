+.PHONY: test clean

test:
	$(MAKE) -C tests/svm all

clean:
	$(MAKE) -C tests/svm clean
