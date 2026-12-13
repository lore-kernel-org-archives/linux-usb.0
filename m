Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797180822;
	b=EWAa4El0FZmegnP2CULLaSk/KE2MZQYoHUFPcmz3kCZKFPRpJTMNn9JtYvZrbV3wHiYm
	 H5dxCxvH38DqMlvKzFWapg4ykUBIiYWYDnmLFPCbKELmvdhhhU0XTU4ZhEb+27fnEpLbz
	 N6PmdZy2dJfkt2/z5rf4qbc0O7k25M1gVSQFM4VQB1xu8ImvhI9qleU1tkRqYGwhUL9fH
	 0jqbcf5o7vfOg0IKeZkyOgHLQ0ZxAuHNQMVVQzDh+B+Q5QcVPUzVF5qQQ/5QcstF/oA47
	 q1BhhS4F25MsQ7VnBc8yVJhQEl7ofOGckiB21+EC0XiSDVBHGoGwM+MlcIFjWl4g/Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B9ZhDJjDovCXZCdnC7iZeYtu301+pm5UaR9bosYotuI=;
	b=gGNiuPR51CinvXxCTEU32ts6vVtbsWzcrjAXmNHL91NyMHPH/xavMK6m3oWhonYa9f9w
	 lcA9bnjft9Rk0TCzrxgT5URbWO0QyaQyRyQnYFIYzpPYhlfK/n3twilCP/b6Qz114rEq6
	 9vQ63/e8VnAczaX7CrN5V6wrqiqbrTRe9B1cWiuMieFD5l1sXL6uC3EgyZxIH6+TPeExW
	 9PwWzZqygqYyG+UGnZUraE5Vzk1rcBpC5eQmkB9WKEL7anhYVDvEZtaxIcYC4iF1XY6hq
	 iGg24R+lsMsCJxbE491vPwf415r6zn/ZejvwGJyMrckE1sUnvEudTinEG5UlXeImJ7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UolQz6y0;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CB85606A329
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 16:53:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CB85606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UolQz6y0
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so25636705e9.3
        for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 08:53:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797180820; x=1797785620; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B9ZhDJjDovCXZCdnC7iZeYtu301+pm5UaR9bosYotuI=;
        b=UolQz6y09IEPen/QztUjc89JRY2uJGv2dLvJLZ1JqmCNfcTlA7Z2sSiOj7JDc3AFFT
         ir4/TYCgm1jCvE6JfbmSshlNzIWZ+shUkoRTjH2VdYCxJp/t8fmmOMx5Tc6MTxo4+o7s
         mLVULkwMj9mNdGU6Y2OujOHemiwzFnCUX32O7oxJicS9eEuwDfvREkj/TP+MIU1qxskY
         R+QxQngBcmaP595oKIk0KFrwbbJuCf34E0ILJf6Cl8Z0MwlewkSnBs0POM9mmrhUVmgb
         r3n/UU6Wp1tBJ3SeHnN2Li/wTHwI5XIg5MtHply+cBUptlwTJveITdra7nFL7HKdxGga
         RYfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797180820; x=1797785620;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B9ZhDJjDovCXZCdnC7iZeYtu301+pm5UaR9bosYotuI=;
        b=RkgtKFejnkhc0nsXdHzwE9sbNNDyCz9HUNGYxmebWVt04EHZi/ITznyoMU8bYRuhs/
         A4MRW/3P1VNbexOz+1nwGZFEHlXaIRBJ8stGqUIKbl+UFPBy+XUTs5LPsI7mMeWFAtwA
         xF1B4WRscOAxNVoRMAlW4dY8AhUEgmpF1efW9+DrealkTsNzOo+8m8t8Efs3bHW/d3J0
         tATXIc/5Wkd8mlX0kUnFrengzjiyBwmfYKLLh1erlB7aZfLziXjkuFHITp/sP0psM7kz
         MW8z38nxIaf6x4cr9d6if8/GaaRKs+zSePt4wDwQbBzfMlLhR5v0lkaoCg4Wy+gyKYZo
         tMZg==
X-Forwarded-Encrypted: i=1; AL+hErFAJSwWqdmc//EGDwNKkJE7qDI0WNTPZzqpD6Lbo2EDhjk+GkpIaQkGUFmcm0c1YN8JtBsmewmWmfA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/mgf2WEsFeVhdPxusuciTW+HgZusVJjV2w5iThcaXogHX+Qxmd
	8LSKe3xokUHK5al82O2NgssEUFuLAqEMgrHts4/iICTJg77Rm5aBbLui
X-Gm-Gg: AZFdTZdLvMOScOpAUwMjnfXorTNjYolUIO1sLhRqc0SWPB/K1vnri79zYQZbRejXqZq
	1+R9EYRMzN3nOw2Gy0d+tnvlISSObWLCBSQrAeQhfrlBF+XblHAYhPlbYq/T+AknC5Voppq0ltJ
	m3pftL/uJnWd5I71g6VfiZ8uuS0odeNMNnfdolF4a7pTAb6njytcYWdxOxo2RoMFA2aALftIbu3
	I5Jn3V9IJIFaSQEHgjqS9IAm5u4pOLY7tOwmXajgXyKspjpwg/9RjycoW39CumbmX5kk0P8/kMl
	US9N/ILCws7/GG59LQh6BasZr5ZxFb9de5DJJ00HouVRQeqykZ3NHWc21Vi2xBDwFnrXmdMbzIC
	NZ7iteDdLlhuhn9w1ucVX4mDK372s3wZGZsjJi6MoIXkJGST7eOKmU+bXkOVhxF20J/ldv43w6C
	SB+bRnFsyfAvyTHyrzHYGlmBxRu1jBcZXUgiIJNzN5K/jww4ZuUl99jrNWexPypSf1oSzxvGAId
	2i/R6k0uMNNa7gYsKAvQrv8g+r8zE4TfS7gOO+P5vaWSHcN8g8NpRDwD+tPFlUI11W8OEajXG8t
	p1ZM7Th8gg96nWoAOJ/ap20Y4aN447m1GR+Iz4GTZsqFuf1l7cciJXQEZBhfpz+IGs6mKea5lw=
	=
X-Received: by 2002:a05:600c:6383:b0:4bc:245f:67ab with SMTP id 5b1f17b1804b1-4bc368cc017mr73016145e9.35.1797180820274;
        Sun, 13 Dec 2026 08:53:40 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a460e3bsm197100865e9.0.2026.12.13.08.53.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 08:53:39 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Sebastian Reichel <sebastian.reichel@collabora.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	Zhendong Liu <yzddmr6@gmail.com>,
	Jameson Thies <jthies@google.com>,
	Ivan Ezequiel Rodriguez <ivanrwcm25@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 7/7] power: supply: qcom_battmgr: Allow charger changes to wake up the system
Date: Sun, 13 Dec 2026 18:53:30 +0200
Message-ID: <20261213165330.1850-1-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <ax31mmrJkgbiZXJL@saturn>
References: <20261211161608.1773-1-tvlad744@gmail.com> <20261211161608.1773-8-tvlad744@gmail.com> <ax31mmrJkgbiZXJL@saturn>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Sebastian,

On Sun, 13 Dec 2026 02:40:15 +0100, Sebastian Reichel wrote:
> On Fri, Dec 11, 2026 at 06:16:08PM +0200, Vladyslav Tymoshchuk wrote:
>> Do not do this for the SC8280XP and X1E80100 variants, as their
>> firmware sends no notification when a charger changes.
>
> Is that verified/confirmed or just an assumption?

Not verified on hardware, I have no SC8280XP or X1E80100. I took it
from commit 87fd20da8ca8 ("power: supply: qcom_battmgr: Notify charger
supplies of online changes"), which says the firmware sends no
notification for the charger supplies when the charging source
changes. That was tested on X1E80100 (Surface Pro 11) only, so for
SC8280XP there is nothing behind it.

I don't think the check is needed: the filter only matches the USB and
wireless property notifications, so on firmware that does not send
them it never triggers, and on firmware that does, it works as on the
other variants. Wakeup stays disabled by default on all of them.
Unless someone with SC8280XP or X1E80100 hardware sees a reason to
keep it, I will drop the variant check and this paragraph in v4.

Thanks,
Vladyslav
