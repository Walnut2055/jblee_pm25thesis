# README.md 템플릿 (이 내용을 복사해서 수정하세요)

# 수도권 PM2.5 농도 분포 특성 연구

안양대학교 일반대학원 환경공학과 미세먼지관리전공
대학원 학위논문 연구 코드 저장소

## 연구 개요
- 연구 주제: [본인 연구 주제 입력]
- 담당 교수: 정광용 교수님
- 연구 기간: 2024.03 ~ 2025.02
- 사용 데이터: AirKorea 측정망, 기상청 관측 자료

## 폴더 구조
pm25-thesis/
├── data/raw/ # 원시 데이터 (gitignore됨)
├── data/processed/ # 정제된 데이터
├── analysis/ # Python 분석 스크립트
├── figures/ # 논문용 그래프
└── docs/ # 논문 초고

## 실행 방법
pip install -r requirements.txt
python analysis/pm25_analysis.py