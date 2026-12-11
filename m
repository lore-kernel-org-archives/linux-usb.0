Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006489;
	b=BYMut8P80BbdgyUiFkSveEsydAp/eoDso/vqmhiY0wYYThEOTV0/pRku0EzoG0oI5uwY
	 gVrP8g71K1ammRocji68Ym7RcNDheGU2FXwVyd0Nbu5RqJRzcieRk8X9udbpQaoJ8hXqj
	 rFudetsNHW1B0BJPv4hKBCDLQy7BGZaBDMybrAuTfTc/mJVjId+JJDC7o8gWoh7qf1i5Y
	 iKy49N5Nx8d9xM2iT3Xj+JaLrzsxbuFkVcwr/vT5CWQocOW4aaa75gA5GcT+DSFEv9XGH
	 o3N74qRkrtBULIw5Bt7DpX2/4BahsmAQADT6ZUXbI2eVj68X0X4/Mxt4qh1HXt++weg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=aEg38lY3QNgTiRK0tPDUrsCNwb82Pmsrhhsi8JiKze0=;
	b=0ZTIEhry0xFtlN4wv+VgPvfaVIp4sbdTda950jGCVcpDkN6xBApCZP/LKyusDZTmlDn/
	 sIXjmqE2Z+IM8t46g2K6NMqvnpiMCn107ehgnlCcEfzE8ZDkI0ZqqOqOnX9VgpI9tPkfT
	 JAiewpDdiJyPGG4nDBnUCPt2IxZYw2EH9dp/dG2nnFDhNPa3g3rtorBU1HKAsr7wyBg+3
	 oVfCen+DmbTa2NwemWlvK/srS8kOAj3bn+g+lpAPPUvTzDBkxxRywpWhvpXxMVDMy/2/J
	 FAL2j1MwLBV+LMCB52UQtr3nEgSwDKFqZ5gSvUkCJZhjyhg0xluZtOQf+f4t+5c0S6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uCvKFPxQ;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1CD2606A33B
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 16:28:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1CD2606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uCvKFPxQ
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38747f42472so1637611eec.0
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 08:28:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006488; x=1797611288; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aEg38lY3QNgTiRK0tPDUrsCNwb82Pmsrhhsi8JiKze0=;
        b=uCvKFPxQGPt14ihLGen4gaxGfc6URVesG/MFJ2dVmFRgLkvGD5fsu/zfelbNaiwkad
         hFeL/Or/weA86O2tHkM/rI8SoCFpWk8A4TGL6fMqh8cwPhreLgMqPFb7hIDqfLMqa9eb
         fRxvwXhTQJ6+zVE418lZgD+cSSgWL1OLylns29Zk5ryvjZjRFUxp2xPOdY8El9V2ADhG
         cbzb98ifvZlHid1jwjqhFB6G6XU6f3xzh5bctyO3fHXsSmcBxG3zwEW3wF/6T1Tx3+St
         nzBCqEgb6sweqWfoCDSHC3RnI4o2V1vWKeuJpjwmGM8yozXQ3jBIZ7Hx8OmKqBQ5+t4g
         3q6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006488; x=1797611288;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aEg38lY3QNgTiRK0tPDUrsCNwb82Pmsrhhsi8JiKze0=;
        b=c/TWgMRmJt3+gHupsVEdQ1Eb843CfNRLmMf0Ptgv+V7q7NMy1DLA3ifyHeRypQFBx3
         +ntB0EHeAifjIZONa+WlhXfrRGW6+2Zhg5diWDCXobf8j84b5zUs9acm+bOam4MMCAsL
         GUrPqh/ezeqU8DJAaeju6joAi7cQOnYK40W62wuruePg7CE9l3uT+npUKZzbLvMx2eeK
         1sxqJ7ks33TwvTMoyz1J7aS/+4F7QqyIeLC/nlKDG4wuFoyWkKu7WYFFCQwK3eFjY67p
         cSnrj4nwCIrW2cQHmNIer8JI6kr1cGkbocydAg7lYDy3hmwRL4E8+zOePbH8LcTdaoQz
         mEdQ==
X-Forwarded-Encrypted: i=1; AL+hErHh5Q5yHZOiJnXcdUyMPnEG9K0XCTJNx0PoW0GIsGBns0Tz1lazCTz9Jo9B9KcOBo1aS2IPrGqJEmk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKgWfusrx1xFpg8W8FDlnsoDte3o4znDG3He2gOAu7DkBc9FiA
	6vOR9ZswdbNB8EhTuFfKpG8vek4RtMOSERqnK44aYzDpYhYOViKhhn4n
X-Gm-Gg: AZFdTZdCgcvHdcms9fgF6n9ZwTbAsc3B8R/rcUeiLX0DWyjAUoZOmutOqobeTWDhQsa
	8xrmAtsRZPIvn4NKWItgmS2Wko4/nnwwz4e6mk+l1/MQE+NOHi/fq3LO22yy2Qutej8klx0v3Lk
	zXhPsu2oa0DXML0eDrd5ybo7rxhLN1sWvARdzDqrnSrfOI9Esx5GZcyuaKcwoXc61wRZmVOvj6I
	2Y7G3XVFo9tFhTbH5I3eT4K2s24aIHTilYPMaVhwTdXx1g4zwtEzLGL+qjKMZ7A3RypuA3BmYgs
	mIW/ydV3kJDqPofPR/H5CheDRiO02rJDx7kWaZrNkHPzlTvKg2GFbU2WMvAPEovRRlD8RhsjeWC
	z02lS8+WpoBT5CGKzEPxvRwB7fX826oJJKuETV3su8yfH3hjz2KHrmudY+N/T3G6A9A87ULnqJg
	v4yEfs5HmK5gdbZLkh41L6raAokbaY6UyXAzvky7cUMPmmRYScLLJ/fh6yEk2ouZek5R2XxWiOG
	Uh3dcQ5Je90kdmSxu2soQMNnjEFkbLuwcPcsss+6jyqdyTWnE4k6CfPFq7aJaLZGH/rF0UcehzB
	WhjfJqADw6heQwr1HtLnhog=
X-Received: by 2002:a05:7301:9f04:b0:389:a992:beeb with SMTP id 5a478bee46e88-389e3610331mr2849441eec.14.1797006488001;
        Fri, 11 Dec 2026 08:28:08 -0800 (PST)
Received: from unix.. ([181.229.23.179])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7460526sm11279220eec.2.2026.12.11.08.28.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:28:07 -0800 (PST)
From: =?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>
To: Vladyslav Tymoshchuk <tvlad744@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	Zhendong Liu <yzddmr6@gmail.com>,
	Jameson Thies <jthies@google.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/7] usb: typec: ucsi: Disable notifications after unregistering the connectors
Date: Fri, 11 Dec 2026 13:27:58 -0300
Message-ID: <20261211162758.2939006-2-ivanrwcm25@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211161608.1773-3-tvlad744@gmail.com>
References: <20261211161608.1773-1-tvlad744@gmail.com> <20261211161608.1773-3-tvlad744@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabling notifications after the connectors are torn down avoids
the timeout: connector work can still be waiting for a completion
that only the notify path signals.

Reviewed-by: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>
