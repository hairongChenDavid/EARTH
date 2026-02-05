To run the EARTH model with paper-aligned defaults, execute:

```bash
bash run.sh
```

This script uses Appendix-B style settings:
- optimizer: SGD (`momentum=0.9`)
- `lr=1e-3`, `weight_decay=1e-5`
- hidden size: `64`
- horizons: `5, 10, 15`
- repeat 5 seeds (`42-46`)

For a single run, use:

```bash
python train.py --model earth_epi --dataset us_hhs --sim_mat us_hhs-adj --epochs 400 --optimizer sgd --momentum 0.9 --weight_decay 1e-5 --horizon 5 --n_hidden 64 --lr 0.001 --seed 42
```
