Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797747411;
	b=UFKkX789lhjMDzU9u+Zbd2xJ3lQJfbv2qExFuKXlQhjBIod9vbHxQX2XUExnfCQAkQuE
	 eSxSAixTb0MtwX3Jy5cfhZxkrBLEjlscOgBGkYTrYITHQ+u5u2kq1pcp7FaA9GOyB4yIO
	 X7g4hUJP16KXfiqJp873OiMdsG27hZod2rsMMSJTKMomJPLbZOooz6RtkmDfu/2D7ZeZT
	 jZ71xrsIYbe9mWFHmG7d3pdsI81VxhO9FX+PU4k8VbTIOZ951+g6R/KiSvj2ix74yoimd
	 Q+WDFL/EIp70Y2/1JyAM4oW7d5kB4AC7Mbf7d/Jnms9P5vhT18zyM4ONAcdxDLpPlYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797747411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/K8xHnPqXx4eOWEzqkevFhuofyQBg+Htx3yimg0CyKU=;
	b=lh+kKqbhImmPkj3f5Xe+BMAewZ2lPSIfMKzt8BayqbPbUtRuwqgULkqTGR/yhGPDhxuL
	 LCI71Ly/ICARz6PIZe+C/9dsV3/+cTtQx0GboRQJpioEkwv645f0dVnPcnh4jPRtdS5rT
	 SpOgLhtllVfY2+wqW0va12nKrdBh/M6wKx0uhIFYXZhch6lVVOix6tFEIQNqhFMm591m/
	 QftVsFh6JPl3dXv3mgtHS+Y95kC2owrBYG4Bu4oepErhcOLaDd+Ydx4nrHgDgfSTwxRrp
	 yUcVJvJbX7O+Xjq/sgylQMPDhwLIa8ZnaWCMOAdpeuducyGafPZOu69TpvbXi7bITQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VPPxFT6q;
	arc=none smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A83C9606A31A
	for <linux-usb@vger.kernel.org>; Sun, 20 Dec 2026 06:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A83C9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VPPxFT6q
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c56e8381bbso1790966e87.1
        for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 22:16:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797747409; x=1798352209; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/K8xHnPqXx4eOWEzqkevFhuofyQBg+Htx3yimg0CyKU=;
        b=VPPxFT6qmV4uTK5wi9mol4iFcCE8/WK6Jut9DHq5fPl9HlaqHjK5VOBCpufa6dSiIH
         9+gFliiTp4FeyQziwIyUSbHnj/Zlax5qnLSRMfDOuP0Giegve7NgbILoyG6yK7PBAZaZ
         WuNa9OSd0A0VIabpPhHBN1MhmP3h2MkFmUejfG9g02aSQZeafufhcS9PfDtpUsvULWnk
         xzdacqnbtSY91/VNqT7w+ak6e9HfqTUBJkUtteFaV/oztMLQ4LUWSY2vk1NzuetYqy57
         NILHAa5x1OflFIzeRTbuJt9OFpNKVcC6rtzYGoaSwlEV3SYNiiT4IsBo2yF+KQJViS/T
         DhKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797747409; x=1798352209;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/K8xHnPqXx4eOWEzqkevFhuofyQBg+Htx3yimg0CyKU=;
        b=1Eqx2hDm6bd5Teu+Z0p0I5uxXyR/IOVZXUHnp/9HVyL2kncA9JVJJ9vodTX3F7XS+Y
         v+pWGNHKf1ays0JdUSZIYMQYOrf/tPDqE1FoNeD/rOtOHks+CFUR42bsl0f6sRSKLLBj
         148fd9oOL5Ij1WETzUDaPPt0sswvR6ODaXptZBFIpd5B+ZRJRR0+846CEeQdJXeAHg1E
         1X38A0UIU+QYboXg6qUmuYLsXCI3gPGnlCDO9BSOMvGTnkKtca6tOulyPQDIoIG34Zz1
         sj7UeNc+goG2AP6Zxx0WrCteJSjhmKltcry/mkkT3tDbWzZ7pFhtk1MicRAVzskBmxGD
         RGnQ==
X-Forwarded-Encrypted: i=1; AL+hErHEIRJ6aUij35PCl4DaZiV3fdoIIwd7SIQ/T0S3ySvc/4BabzCN/hhRAfRhWVSYmzr2SKp0/dn8mPw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUGuWi2F1CptjSG3rIlGsbi6SA0M/2Cdn50VF5hBp93g1M9Ssv
	wlO7La/e8Hf3K4xeqJ+JiJ2uxKKBHvO7wRsPqZBFUd2CIggZaex0ds6jGAOkTw==
X-Gm-Gg: AZFdTZeoZzSdKuiJFBhxn28NUkTXjz3lFNjSW/6bQa9TFdfmXU3GNm5s/zFE0LhiKpZ
	I9rkB7RwOt9fb+ZHF63Ivo0S/S0BzWsoRD+OoKFFLs8uteucVKKJnxeFEua+j14Y6MoRitCc8sq
	YrcmC7o88y3r7Tsez0jR3M1tygizzxSXjlZqRl0e93WI90yF/JkiKDr0/CGOpxPR6eS1Lh7HXnf
	ph5WBebueubyaZtIWcobhg0VDsYEIebHWjzZmqhLBP2g/ga90NiDA+jewavcFn4O3aFJntBn+df
	TwHMWED2VmNduE0qBzI4K5V/coVvZIkJJ9R/Mzo8ooIKmALDVFNC6ecHYtucwcmtJkfdTJddzKM
	J4ft3aSbBWig8X84c9BtQTnwUC4e1WXOTQDy6TVM7wCo+GveHhUBVTBxtPKzLNAqPVMxz20Db0e
	kC7e1lOjjCayXAUyQ6YUf+SvwBT7d47WmIb5t48octKTF5pDEN9eThax7k+NGxKMMvwdO5OuaQK
	BC49zwwNMy43Ei9Ex7pCYWgbgbl1VSEVjS5EJRvAXV+PyU+eXpjr5Khy5OuOWoe+1vfL3CyGxJK
	Ih/Xwfy94vw4Cr7iFoo3rah3jzX8PAxlZF1qQhhpRCVN9Pe3cYPsfCQggZ81OTG51ePYhebPPUy
	GQoa+9A==
X-Received: by 2002:a05:6512:3f23:b0:5c5:6a76:527a with SMTP id 2adb3069b0e04-5c57982ab01mr732884e87.34.1797747408421;
        Sat, 19 Dec 2026 22:16:48 -0800 (PST)
Received: from [127.0.0.1] ([178.95.1.19])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b8bf4sm723014e87.20.2026.12.19.22.16.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 22:16:47 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v2] usb: typec: qcom-pmic-typec: wait for CC debounce in get_cc()
Date: Sun, 20 Dec 2026 11:16:43 +0500
Message-ID: <20261220061643.87281-1-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <3cefe543-a9f6-4d4a-ba50-dd2ae1cd5c32@linaro.org>
References: <20261217115826.66055-1-vladislav.poplavskiy2004@gmail.com> <b187b1d1-abc0-421a-a96e-4625deef782c@linaro.org> <179757083785.32226.793999971765487776@gmail.com> <3cefe543-a9f6-4d4a-ba50-dd2ae1cd5c32@linaro.org>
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

> Don't you rely on the delayed work in that series ?

Yes, in v4 4/4 I added cc_pending so the existing delayed work
could report CC changes that arrived during the 2 ms debounce
window. Once I removed cc_debounce_dwork and debouncing_cc, I
could drop cc_pending and call tcpm_cc_change() and
tcpm_vbus_change() directly from qcom_pmic_typec_port_resume().

I could wake my Xiaomi Pad 6 by plugging in the charger or
unplugging it. With cable wakeup disabled, the tablet sent a Hard
Reset after resume and renegotiated 9 V at 2 A after an 810 ms
drop in VBUS.

For v3, I'd have get_cc() check TYPEC_DEBOUNCE_DONE and the
attach bit in register 0x1509 (1/2), then remove the delayed work
(2/2). Would you be OK with me sending v3 first and rebasing the
Hard Reset and wakeup series (v5) on top?
