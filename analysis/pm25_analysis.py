# analysis/pm25_analysis.py에 기준 코드가 없다면 main에서 먼저 추가
pm25_threshold = 25 # 국내 PM2.5 일평균 관리 기준 (실습용)

def is_high_pm25(value):
    return value >= pm25_threshold

# 기준 코드를 새로 추가했다면 main에 먼저 저장
git add analysis/pm25_analysis.py
git commit -m "PM2.5 기준값 함수 추가"
git push