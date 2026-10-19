from mrjob.job import MRJob

class AverageValues(MRJob):
    def mapper(self, _, line):
        key, value = line.split()
        yield(key, int(value))

    def reducer(self, key, values):
        values = list(values)
        yield key, sum(values)/len(values)


if __name__ == '__main__':
    AverageValues.run()
