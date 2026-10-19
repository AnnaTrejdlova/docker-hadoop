from mrjob.job import MRJob

class UniqueWords(MRJob):
    def mapper(self, _, line):
        for word in line.split():
            yield(word, None)

    def reducer(self, word, _):
        yield word, None


if __name__ == '__main__':
    UniqueWords.run()
