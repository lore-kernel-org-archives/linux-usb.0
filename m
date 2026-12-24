Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798076827;
	b=KVfo4NMReUZZwRI5Yxj5MWH2/bfzv8AhyrkOuMVk8ITK7OTTLL0wedZVELvd4K1CI1Vp
	 aG9uURWI7tqdwtHn3SBFAvTo+EqjhIjErG9eeFu9JNTsid8PvLvh3PtJ+OxBkCJfOH+k1
	 DD8OaSSrHGx93hKYzSccaATrxaAE/B3/LAQKsFfl9ff8DCTfhT4sabUXGcd5fJ2d8H6Sy
	 nbjsdMcSbNjmTPinULG51EXDwlm6JGV7e2hdh04+WT9jxFH8BC8vO4l21q/wS62lqq2/S
	 a/2cAfU5h8fRE053GD6Y5uNNAHemUcxtWbPWM6KgymshmjzLO/S8595O80hcBMG6M0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798076827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=glg8dSCcZxtc9YnosCBTS7ZfSmw0ZLLo5XaYzcQg1mI=;
	b=qDhuqHkuLSqFFpQzzaTtEpOWxXP94wTJG7JryE2C4fDQXOfoOchdueSUaYVaLU/o2mbK
	 7ogdkksZY/T6pZoC/8eYkJcMfV1KbyxI4wh1TdQMWfGROIWk4RyiroWjPsk9pjDYROX+E
	 sIRjlPrgrX54WaA2HBv+PKu9cjrhI6rkivA+H582ZKH4Tc739KL2+ArNcK4KxJ5m/DsG2
	 SsHrNkVzsNyuAy/CnIlknJffQYaSm8SzmnJGSSWLn14/3rPYZVLVcIyMVsZDdpWGmIsAP
	 YSMGy9SllPLLrUPmoMkQ/zuonVRIU/ol+PKm3AQk5RyLUSxym5mXkc44rys+8HUZxjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GNBd1uxi;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F78F606A31F
	for <linux-usb@vger.kernel.org>; Thu, 24 Dec 2026 01:47:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F78F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GNBd1uxi
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so21501255e9.2
        for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 17:47:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798076825; x=1798681625; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=glg8dSCcZxtc9YnosCBTS7ZfSmw0ZLLo5XaYzcQg1mI=;
        b=GNBd1uxijjmWfTRk+DKAhLPM7JBGnn4V1SU9i5iOQX5sokW7r/fwy6CNRr7vRA7yX3
         vEbVLFYJDnMRsTQWywe/c1qmw+Iv93O2WOvbdtI/IOhIzT8VqbNx8SIS/cnqvXGNjAd8
         oCp1zH9uxo1aXheJ523tSi/vALddNE9T20KODEp5CHkJwEvExNLSj46ONi9MbgtlkVV8
         oljDDkiO0iNUfFz9PCF9KK63FJqTQ25TgB9oOki7704X5nQc2ikhzURTTtSupFfMlTIh
         QyXsBozAGwqDXbMB5yQPCyKpaYlDCXZjTkOVBhWJYoBQF9YnHxk+yBQYe1BLzhTqaTo7
         bMKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798076825; x=1798681625;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=glg8dSCcZxtc9YnosCBTS7ZfSmw0ZLLo5XaYzcQg1mI=;
        b=0Z7nJOsmiNYb5NBaxsBd9kNv/KcYFypiACZOoVQKOUE4s+rFd9BEE/eLpAh68HNaAw
         eVt/2nuzmNk4fZhSjUtDDJ0Kulu5l5DbPO2G90De1PBtvjU8AQQvEb+XiFJt/PGLmzE+
         1VRLEJEIQX5/R6w/7b9wfXxGeaDQR/n/KMDRUn5eRWXS5hlxTBAOU+WwasloCClx4tdO
         JRzlLmPvr4rEnVF699j2wLGz+XScA040PWkSbHf9Jm6urAJ1XuJOMtfvG1eWWG9nDOTi
         yyYBQB2ZJq6MO5XswiMS7f9WoB3BMilAzSE/jAS5rzY4CDTp7LVETa01EFCePS40WLs8
         vqwQ==
X-Forwarded-Encrypted: i=1; AL+hErHRfehd/6CP2bESA3RJB8E5YRy4MyiBkTt1DzY2KnL8H7QBNhlUtb9x6/1sW72/YIQzbpIiGiKG6Io=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJHqRpkUsksHQNy0xb17+wtF4CRiFesfMI4yeEMNM7yMQmuDzt
	ZQqQj+z1ZwiI9kpQ9MQnV3J9MvfuPB9deisdaNb26swO7U7rZ0Qpcf86
X-Gm-Gg: AZFdTZehyDt8/38l85DDKGhxP/t4hhxXMKkd3priBUAsAIKnt5eC97U3a8v2XFEKydo
	kOU43c/V3VkOzF5F+bWYrzt2VY/4zG1xzIaj2k8J4L5+JIqqLIfpSr3ko9SaK3HvSn/H76Q6I67
	EQWHPkzcth2ODyg9jOCaAhEkWjqORbSnab9XqDZxqIfiEdkj1OOunG/F3yHY2qRwXkTxcU6XV2Y
	qqt+YHd8NDsjYCIoUp+CsTN4ZscNC5ljs/6U8Qc8HzA77UD9yiW+8ziAcVLhzyNXPrOJvMkGVLF
	9fsesk4Y/c9KnZ76+QwON7nPjLz1cZXYUHLfIwsGjqjU/nOFPQuPTNmBFIwUkql8EzUzibm1o6x
	CzQZTZuq3PhyKYVdmPpNqDbsE/SAJZ1xjUoyV8yaRhMCCWtxbGmYtYoenpFg/vWlSPw7B4i1+iz
	GIE5N0GvnMWa/lkPLY5p/5+ZTNbGApe55nXxAuwiAxyektOxa4rixZF9lL7vctv2X+ObJMCvzsH
	tmEvz3dyjokWxTBvjdo3kE+vefC7t/QUMrjfKIjwEde7qAbl0ZO4noDQc2CYHyaoc4yCmkOJH98
	cD3ypcqp5KqnLhHN3RnNKZ/sw/7tACbwXd1cFsp0oG5wjGYekepRQmHXVhKq9YUDcUioWifYHna
	wxhbgOygMDkbtQVktBuo=
X-Received: by 2002:a05:600c:8b84:b0:4bc:245f:67ab with SMTP id 5b1f17b1804b1-4bdcf8c0617mr108936325e9.35.1798076825292;
        Wed, 23 Dec 2026 17:47:05 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc96c7b69sm89217725e9.3.2026.12.23.17.47.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:47:04 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Paul Menzel <pmenzel@molgen.mpg.de>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mingxuan Guo <gmx472@qq.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Andrei Kuchynski <akuchynski@chromium.org>,
	Chia-Lin Kao <acelan.kao@canonical.com>,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] usb: typec: ucsi: Do not run connector work during system suspend
Date: Thu, 24 Dec 2026 03:46:54 +0200
Message-ID: <20261224014654.14247-1-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <152a850e-33cd-460d-afef-8b2550ce7b28@molgen.mpg.de>
References: <cover.1798025836.git.tvlad744@gmail.com> <152a850e-33cd-460d-afef-8b2550ce7b28@molgen.mpg.de>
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

Hi Paul,

Thanks a lot for testing the series and sharing the QEMU mock setup. On
my tablet I could only run ucsi_suspend() from a debug hook, so it is
good to have confirmation that patch 1 is needed with a ucsi_acpi-like
suspend setup too.

I plan two small changes to patch 2 for v2 (after waiting a bit for any
other comments):

- Keep the cancel_work_sync(&ucsi->connector[i].work) loop in
  ucsi_suspend() and clear EVENT_PENDING when cancel_work_sync() returns
  true. That preserves your commit on kexec jump and /dev/snapshot
  restore (where workqueues are not frozen). It also avoids leaving a
  stale EVENT_PENDING across suspend while ucsi_resume_work() re-enables
  notifications before thaw. I reproduced that with a two-connector
  mock: a change on the second connector got dropped and was cleared by
  the first connector's ACK.

- Drop WQ_MEM_RECLAIM from con->wq (leaving only WQ_FREEZABLE) to avoid
  check_flush_dependency() warnings if partner work flushes a regular
  workqueue.

Your results are for v1, so could you run the tests again on v2? If they
pass, may I add your Tested-by?

I agree the canceled ucsi_init_work() case is best handled separately.
Do you want to send that fix?

Thanks,
Vladyslav
