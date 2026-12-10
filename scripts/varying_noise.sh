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
    'python ../src/main.py --approximate_posterior="FullRankCovariance" --D=1 --experiment_path="/cluster/home/eharve06/overfitting-ELBO/experiments/gp_dataset/fullrank_varying_noise_D=1_kernel=RBF_N=20_num_samples=500_R=1024_seed=0.csv" --kernel="RBF" --N=20 --noise 0.0001 0.00025118864315095795 0.000630957344480193 0.001584893192461114 0.003981071705534973 0.01 0.025118864315095822 0.06309573444801936 0.15848931924611143 0.3981071705534973 1.0 2.5118864315095824 6.309573444801943 15.848931924611142 39.81071705534978 100.0 251.18864315095823 630.9573444801943 1584.893192461114 3981.0717055349774 10000.0 --num_samples=500 --R=1024 --seed=0'
    'python ../src/main.py --approximate_posterior="DiagonalCovariance" --D=1 --experiment_path="/cluster/home/eharve06/overfitting-ELBO/experiments/gp_dataset/diagonal_varying_noise_D=1_kernel=RBF_N=20_num_samples=500_R=1024_seed=0.csv" --kernel="RBF" --N=20 --noise 0.0001 0.00025118864315095795 0.000630957344480193 0.001584893192461114 0.003981071705534973 0.01 0.025118864315095822 0.06309573444801936 0.15848931924611143 0.3981071705534973 1.0 2.5118864315095824 6.309573444801943 15.848931924611142 39.81071705534978 100.0 251.18864315095823 630.9573444801943 1584.893192461114 3981.0717055349774 10000.0 --num_samples=500 --R=1024 --seed=0'
    'python ../src/main.py --approximate_posterior="FullRankCovariance" --D=1 --experiment_path="/cluster/home/eharve06/overfitting-ELBO/experiments/gp_dataset/fullrank_varying_noise_D=1_kernel=Matern_N=20_num_samples=500_R=1024_seed=0.csv" --kernel="Matern" --N=20 --noise 0.0001 0.00025118864315095795 0.000630957344480193 0.001584893192461114 0.003981071705534973 0.01 0.025118864315095822 0.06309573444801936 0.15848931924611143 0.3981071705534973 1.0 2.5118864315095824 6.309573444801943 15.848931924611142 39.81071705534978 100.0 251.18864315095823 630.9573444801943 1584.893192461114 3981.0717055349774 10000.0 --num_samples=500 --R=1024 --seed=0'
    'python ../src/main.py --approximate_posterior="DiagonalCovariance" --D=1 --experiment_path="/cluster/home/eharve06/overfitting-ELBO/experiments/gp_dataset/diagonal_varying_noise_D=1_kernel=Matern_N=20_num_samples=500_R=1024_seed=0.csv" --kernel="Matern" --N=20 --noise 0.0001 0.00025118864315095795 0.000630957344480193 0.001584893192461114 0.003981071705534973 0.01 0.025118864315095822 0.06309573444801936 0.15848931924611143 0.3981071705534973 1.0 2.5118864315095824 6.309573444801943 15.848931924611142 39.81071705534978 100.0 251.18864315095823 630.9573444801943 1584.893192461114 3981.0717055349774 10000.0 --num_samples=500 --R=1024 --seed=0'
)

eval "${experiments[$SLURM_ARRAY_TASK_ID]}"

conda deactivate