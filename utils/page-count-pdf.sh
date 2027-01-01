total=$(pdfinfo main.pdf | awk '/^Pages:/{print $2}')

# The Rules exclude the cover and ToC/LoF/LoT from the limit.
# Adjust NON_COUNTED when the ToC grows beyond one page.
NON_COUNTED=2   # 1 cover + 1 ToC page
effective=$(( total - NON_COUNTED < 0 ? 0 : total - NON_COUNTED ))
echo "Total: ${total} pages; effective (minus cover/ToC): ${effective} / 35"
if [ "${effective}" -gt 35 ]; then
  echo "::warning::Report is ${effective} effective pages - over the 35-page limit."
  exit 1
fi
