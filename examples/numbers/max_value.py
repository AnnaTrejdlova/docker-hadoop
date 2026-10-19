from mrjob.job import MRJob

class MaxValue(MRJob):
    def mapper(self, _, line):
        yield("max", int(line))

    def reducer(self, key, values):
        yield(key, max(values))


if __name__ == '__main__':
    MaxValue.run()
