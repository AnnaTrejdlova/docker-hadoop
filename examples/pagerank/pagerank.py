from mrjob.job import MRJob

class PageRank(MRJob):
    def mapper(self, _, line):
        source, *targets = line.split()
        rank = 1.0 / len(targets)
        for target in targets:
            yield target, rank

    def reducer(self, target, ranks):
        rank = 0.15 + 0.85 * sum(ranks)
        yield target, rank


if __name__ == '__main__':
    PageRank.run()
