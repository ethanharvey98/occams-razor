#!/bin/bash
#SBATCH --array=0-3%8
#SBATCH --constraint="a100-40G"
#SBATCH --error=/cluster/tufts/hugheslab/eharve06/slurmlog/err/log_%j.err
#SBATCH --gres=gpu:a100:1
#SBATCH --mem=16g
#SBATCH --ntasks=4
#SBATCH --output=/cluster/tufts/hugheslab/eharve06/slurmlog/out/log_%j.out
#SBATCH --partition=gpu
#SBATCH --time=48:00:00

#source ~/.bashrc
source /cluster/home/eharve06/bashrc_bkp_06222026
conda activate l3d_2024f_cuda12_1

# Define an array of commands
experiments=(
    'python ../src/main.py --approximate_posterior="FullRankCovariance" --D=1 --experiment_path="/cluster/home/eharve06/overfitting-ELBO/experiments/gp_dataset/fullrank_varying_N_D=1_kernel=RBF_noise=0.1_num_samples=500_R=100_seed=0.csv" --kernel="RBF" --N 1 2 3 4 6 10 16 25 40 63 100 158 251 398 631 1000 1585 2512 3981 6310 10000 --noise=0.1 --num_samples=500 --R=100 --seed=0'
    'python ../src/main.py --approximate_posterior="DiagonalCovariance" --D=1 --experiment_path="/cluster/home/eharve06/overfitting-ELBO/experiments/gp_dataset/diagonal_varying_N_D=1_kernel=RBF_noise=0.1_num_samples=500_R=100_seed=0.csv" --kernel="RBF" --N 1 2 3 4 6 10 16 25 40 63 100 158 251 398 631 1000 1585 2512 3981 6310 10000 --noise=0.1 --num_samples=500 --R=100 --seed=0'
    'python ../src/main.py --approximate_posterior="FullRankCovariance" --D=1 --experiment_path="/cluster/home/eharve06/overfitting-ELBO/experiments/gp_dataset/fullrank_varying_N_D=1_kernel=Matern_noise=0.1_num_samples=500_R=100_seed=0.csv" --kernel="Matern" --N 1 2 3 4 6 10 16 25 40 63 100 158 251 398 631 1000 1585 2512 3981 6310 10000 --noise=0.1 --num_samples=500 --R=100 --seed=0'
    'python ../src/main.py --approximate_posterior="DiagonalCovariance" --D=1 --experiment_path="/cluster/home/eharve06/overfitting-ELBO/experiments/gp_dataset/diagonal_varying_N_D=1_kernel=Matern_noise=0.1_num_samples=500_R=100_seed=0.csv" --kernel="Matern" --N 1 2 3 4 6 10 16 25 40 63 100 158 251 398 631 1000 1585 2512 3981 6310 10000 --noise=0.1 --num_samples=500 --R=100 --seed=0'
)

eval "${experiments[$SLURM_ARRAY_TASK_ID]}"

conda deactivate