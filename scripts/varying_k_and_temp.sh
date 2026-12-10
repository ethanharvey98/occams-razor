#!/bin/bash
#SBATCH --array=0-3%8
#SBATCH --error=/cluster/tufts/hugheslab/eharve06/slurmlog/err/log_%j.err
#SBATCH --gres=gpu:h200:1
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
    'python ../src/main.py --approximate_posterior="LowRankPlusDiagonalCovariance" --D=1 --experiment_path="/cluster/home/eharve06/overfitting-ELBO/experiments/gp_dataset/lowrank_plus_diagonal_varying_k_and_temp_D=1_kernel=RBF_N=20_noise=0.1_num_samples=500_R=1024_seed=0.csv" --k 0 51 102 154 205 256 307 358 410 461 512 563 614 666 717 768 819 870 922 973 1024 --kernel="RBF" --N=20 --noise=0.1 --num_samples=500 --R=1024 --seed=0 --temp 0.001 0.01 0.1 1.0'
    'python ../src/main.py --approximate_posterior="LowRankPlusDiagonalCovariance" --cold 0.001 0.01 0.1 1.0 --D=1 --experiment_path="/cluster/home/eharve06/overfitting-ELBO/experiments/gp_dataset/lowrank_plus_diagonal_varying_k_and_cold_D=1_kernel=RBF_N=20_noise=0.1_num_samples=500_R=1024_seed=0.csv" --k 0 51 102 154 205 256 307 358 410 461 512 563 614 666 717 768 819 870 922 973 1024 --kernel="RBF" --N=20 --noise=0.1 --num_samples=500 --R=1024 --seed=0'    
    'python ../src/main.py --approximate_posterior="LowRankPlusDiagonalCovariance" --D=1 --experiment_path="/cluster/home/eharve06/overfitting-ELBO/experiments/gp_dataset/lowrank_plus_diagonal_varying_k_and_temp_D=1_kernel=Matern_N=20_noise=0.1_num_samples=500_R=1024_seed=0.csv" --k 0 51 102 154 205 256 307 358 410 461 512 563 614 666 717 768 819 870 922 973 1024 --kernel="Matern" --N=20 --noise=0.1 --num_samples=500 --R=1024 --seed=0 --temp 0.001 0.01 0.1 1.0'
    'python ../src/main.py --approximate_posterior="LowRankPlusDiagonalCovariance" --cold 0.01 0.001 0.01 0.1 1.0 --D=1 --experiment_path="/cluster/home/eharve06/overfitting-ELBO/experiments/gp_dataset/lowrank_plus_diagonal_varying_k_and_cold_D=1_kernel=Matern_N=20_noise=0.1_num_samples=500_R=1024_seed=0.csv" --k 0 51 102 154 205 256 307 358 410 461 512 563 614 666 717 768 819 870 922 973 1024 --kernel="Matern" --N=20 --noise=0.1 --num_samples=500 --R=1024 --seed=0'
)

eval "${experiments[$SLURM_ARRAY_TASK_ID]}"

conda deactivate