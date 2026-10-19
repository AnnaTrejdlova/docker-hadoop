from mrjob.job import MRJob

class NumRows(MRJob):
    def mapper(self, _, line):
        yield("count", 1)

    def reducer(self, key, values):
        yield key, sum(values)


if __name__ == '__main__':
    NumRows.run()
