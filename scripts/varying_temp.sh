#!/bin/bash
#SBATCH --array=0-3%8
#SBATCH --error=/cluster/tufts/hugheslab/eharve06/slurmlog/err/log_%j.err
#SBATCH --gres=gpu:rtx_6000:1
#SBATCH --mem=16g
#SBATCH --ntasks=4
#SBATCH --output=/cluster/tufts/hugheslab/eharve06/slurmlog/out/log_%j.out
#SBATCH --partition=hugheslab
#SBATCH --time=48:00:00

#source ~/.bashrc
source /cluster/home/eharve06/bashrc_bkp_06222026
conda activate l3d_2024f_cuda12_1

# Define an array of commands
experiments=(
    'python ../src/main.py --approximate_posterior="DiagonalCovariance" --D=1 --experiment_path="/cluster/home/eharve06/overfitting-ELBO/experiments/gp_dataset/diagonal_varying_temp_D=1_kernel=RBF_N=20_noise=0.1_num_samples=10_R=1024_seed=0.csv" --kernel="RBF" --N=20 --noise=0.1 --num_samples=10 --R=1024 --seed=0 --temp 0.0001 0.0003 0.001 0.003 0.01 0.03 0.1 0.3 1.0'
    'python ../src/main.py --approximate_posterior="DiagonalCovariance" --cold 0.0001 0.0003 0.001 0.003 0.01 0.03 0.1 0.3 1.0 --D=1 --experiment_path="/cluster/home/eharve06/overfitting-ELBO/experiments/gp_dataset/diagonal_varying_cold_D=1_kernel=RBF_N=20_noise=0.1_num_samples=10_R=1024_seed=0.csv" --kernel="RBF" --N=20 --noise=0.1 --num_samples=10 --R=1024 --seed=0'    
    'python ../src/main.py --approximate_posterior="DiagonalCovariance" --D=1 --experiment_path="/cluster/home/eharve06/overfitting-ELBO/experiments/gp_dataset/diagonal_varying_temp_D=1_kernel=Matern_N=20_noise=0.1_num_samples=10_R=1024_seed=0.csv" --kernel="Matern" --N=20 --noise=0.1 --num_samples=10 --R=1024 --seed=0 --temp 0.0001 0.0003 0.001 0.003 0.01 0.03 0.1 0.3 1.0'
    'python ../src/main.py --approximate_posterior="DiagonalCovariance" --cold 0.0001 0.0003 0.001 0.003 0.01 0.03 0.1 0.3 1.0 --D=1 --experiment_path="/cluster/home/eharve06/overfitting-ELBO/experiments/gp_dataset/diagonal_varying_cold_D=1_kernel=Matern_N=20_noise=0.1_num_samples=10_R=1024_seed=0.csv" --kernel="Matern" --N=20 --noise=0.1 --num_samples=10 --R=1024 --seed=0'
)

eval "${experiments[$SLURM_ARRAY_TASK_ID]}"

conda deactivate