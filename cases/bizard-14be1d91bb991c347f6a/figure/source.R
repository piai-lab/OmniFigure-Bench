# Standard inputs materialized by OmniFigure Corpus 1.13.0.
sessioninfo::session_info("attached")
ggseqlogo_sample <- read.csv(gzfile("data/001-ggseqlogo_sample.gz"), check.names=FALSE)

head(pfms_dna,n = 1)

head(seqs_aa, n = 1)[[1]][1:3]

#| label: fig-1BasicMotif
#| fig-cap: "Basic Motif"
#| out.width: "95%"
#| warning: false

# Using sequence vectors
ggseqlogo(seqs_dna$MA0001.1)
# Using PFM matrix
ggseqlogo(pfms_dna$MA0018.2)
# Plotting using ggplot syntax
ggplot() + geom_logo( seqs_dna$MA0001.1 ) + theme_logo()

#| label: fig-2MultiMotif
#| fig-cap: "Multi-motif plot"
#| out.width: "95%"
#| warning: false

# Draw multiple motifs
ggseqlogo(seqs_dna, ncol=4)

# Equivalent to
p <- ggplot() + geom_logo(seqs_dna) + theme_logo() + 
  facet_wrap(~seq_group, ncol=4, scales='free_x')

#| label: fig-3-1ColorMotif1
#| fig-cap: "Adjust color scheme 1"
#| out.width: "95%"
#| warning: false

# Preset color scheme for DNA sequences
ggseqlogo(seqs_dna$MA0001.1, col_scheme='nucleotide')

#| label: fig-3-1ColorMotif2
#| fig-cap: "Adjust color scheme 2"
#| out.width: "95%"
#| warning: false

# Color scheme of amino acid sequences
ggseqlogo(seqs_aa$AKT1, col_scheme='chemistry')

#| label: fig-3-1ColorMotif3
#| fig-cap: "Adjust color scheme 3"
#| out.width: "95%"
#| warning: false

# Custom discrete color scheme
cs1 <- make_col_scheme(chars=c('A', 'T', 'C', 'G'), 
                      groups=c('gr1', 'gr1', 'gr2', 'gr2'), 
                      cols=c('purple', 'purple', 'blue', 'blue'))
ggseqlogo(seqs_dna$MA0001.1, col_scheme=cs1)

#| label: fig-3-1ColorMotif4
#| fig-cap: "Adjust color scheme 4"
#| out.width: "95%"
#| warning: false

# Custom continuous color scheme
cs2 <- make_col_scheme(chars=c('A', 'T', 'C', 'G'), values=1:4)
ggseqlogo(seqs_dna$MA0001.1, col_scheme=cs2)

#| label: fig-3-2FontMotif
#| fig-cap: "Adjust font and stacking"
#| out.width: "95%"
#| warning: false

# View all available fonts
list_fonts(F)

# Use a specific font
ggseqlogo(seqs_dna$MA0001.1, font='helvetica_bold', stack_width=0.8)

#| label: fig-3-3ThemeMotif
#| fig-cap: "Adjust the axes and themes"
#| out.width: "95%"
#| warning: false

ggseqlogo(seqs_dna$MA0001.1) + 
  theme_classic() +
  theme(axis.text.x = element_text(angle=45, hjust=1)) +
  labs(x='Position', y='Bits', title='Transcription Factor Binding Motif')

#| label: fig-4MethodMotif
#| fig-cap: "Sequence logo calculation method"
#| out.width: "95%"
#| warning: false

p1 <- ggseqlogo(seqs_dna$MA0001.1, method='bits')  # Information content
p2 <- ggseqlogo(seqs_dna$MA0001.1, method='prob')  # probability
gridExtra::grid.arrange(p1, p2, ncol=2)

#| label: fig-4NamespaceMotif1
#| fig-cap: "Sequence types and namespaces 1"
#| out.width: "95%"
#| warning: false

# Numerical sequence
seqs_numeric <- chartr('ATGC', '1234', seqs_dna$MA0001.1)
ggseqlogo(seqs_numeric, method='prob', namespace=1:4)

#| label: fig-4NamespaceMotif2
#| fig-cap: "Sequence types and namespaces 2"
#| out.width: "95%"
#| warning: false

# Greek alphabet sequence
seqs_greek <- chartr('ATGC', 'δεψλ', seqs_dna$MA0001.1)
ggseqlogo(seqs_greek, namespace='δεψλ', method='bits')

#| label: fig-4CustomHeightMotif
#| fig-cap: "Custom height logo"
#| out.width: "95%"
#| warning: false

# Create a custom height matrix
custom_mat <- matrix(rnorm(20), nrow=4, 
                    dimnames=list(c('A', 'T', 'G', 'C')))
ggseqlogo(custom_mat, method='custom', seq_type='dna') + 
  ylab('my custom height')

#| label: fig-4LabelMotif
#| fig-cap: "Sequence identifier"
#| out.width: "95%"
#| warning: false

ggplot() + 
  annotate('rect', xmin=0.5, xmax=3.5, ymin=-0.05, ymax=1.9, 
           alpha=0.1, col='black', fill='yellow') +
  geom_logo(seqs_dna$MA0001.1, stack_width=0.90) + 
  annotate('segment', x=4, xend=8, y=1.2, yend=1.2, size=2) +  # Note that starting with ggplot2 version 3.4.0, the size parameter for adjusting line thickness has been changed to the linewidth parameter. Users of the new version of ggplot2 are advised to change size to linewidth.
  annotate('text', x=6, y=1.3, label='Text annotation') + 
  theme_logo()

#| label: fig-4CowplotMotif
#| fig-cap: "Combining multiple plots"
#| out.width: "95%"
#| warning: false

# Generate sequence logo
p1 <- ggseqlogo(seqs_dna$MA0008.1) + 
  theme(axis.text.x=element_blank())

# Create sequence alignment data
aln <- data.frame(
  letter=strsplit('AGATAAGATGATAAAAAGATAAGA', '')[[1]], 
  species=rep(c('a', 'b', 'c'), each=8),
  x=rep(1:8, 3)
)
aln$mut <- 'no'
aln$mut[c(2,15,20,23)] <- 'yes'

# Generate sequence alignment plot
p2 <- ggplot(aln, aes(x, species)) +
  geom_text(aes(label=letter, color=mut, size=mut)) + 
  scale_x_continuous(breaks=1:10, expand=c(0.105, 0)) + 
  xlab('') + 
  scale_color_manual(values=c('black', 'red')) + 
  scale_size_manual(values=c(5, 6)) + 
  theme_logo() + 
  theme(legend.position='none', axis.text.x=element_blank())

# Creating a conservative bar chart
bp_data <- data.frame(x=1:8, conservation=sample(1:100, 8))
p3 <- ggplot(bp_data, aes(x, conservation)) +
  geom_bar(stat='identity', fill='grey') + 
  theme_logo() + 
  scale_x_continuous(breaks=1:10, expand=c(0.105, 0)) + 
  xlab('')

# Composite plots
cowplot::plot_grid(p1, p2, p3, ncol=1, align='v')