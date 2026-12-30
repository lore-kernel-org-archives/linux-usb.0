Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627798;
	b=V3ez9kjdrDyYSrxCfgwuaRespXGUXM0WzHHE6nlmZMMynEja/b41cwNs/T0mOS7ppulN
	 85eM0VPAc8w//Id9gB4xWO0KsjjxNttwXa6Dz6qE50KaEX0hI6K7+O7rQnVkon4mlIX0k
	 fEIy3m/SxAKwxWzuSVatJCo8fW2oXJCzzp0u/075EBD3mMO8pWeGmZpxF0FNjB5d3BEv3
	 NC/+VxHlYXqMO3CpL+gMRkzretAAe0jPcvguoBD+IwVkM2EF9JtyzpdtJduloXNrpaQaS
	 IgYEozoYMS5KNtnVmSd/RHwKpt1C3nCYHk/y9C/Sp2Y9LYnLdHMjaXsuCc6rvfZQ1Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JCpTjsQjrRafDw2m72KPu8KqyHt0urNRY2yut8YdzQo=;
	b=vdhBBUpTC7t+BKAcRy/u6KzAE7+WkLHSINCQwA5+lhn+eSFbw00inQxDQ7DVtHR+4ZaM
	 N0xnGMsz0ApobiozOcPrrdAfmVv2k8qwhmXQ5P9FGk29U9sGVTEoSo+v0MLOjpUWXIMGX
	 mO7A4mvGNexEWwcawkpKeh7kDZxUhoEN4sLKLPZX09RqhZRirs89SXTfHz752EalSNUku
	 lphm0T1XNsu7dE7k9/fcoPasDMPbDRTTPbNp3QUH/qccL3B9r6fA+juIO2519pm7EEN6y
	 6vH+6M410MoPWZ1B3dFYXDQYo1TkgnusAwyDIRAB7hzYAlxOAU+nKSdeDhyZLoYbbPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oS3rhLcW;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DBAE606A335
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 10:49:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DBAE606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oS3rhLcW
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6d2903075dbso5912027a12.3
        for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 02:49:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627797; x=1799232597; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JCpTjsQjrRafDw2m72KPu8KqyHt0urNRY2yut8YdzQo=;
        b=oS3rhLcW9zbcJH86O5LdQyQaRaeP1cJgF6CpW9u7yee+sFgGuskjYrxjlVjonDxN46
         uQq6+80udlGSCXcVwpp3DaHE2jQ7STg7FQG6K7oGaQHhjEMgUyEOw0G43LXqdk4hDk3n
         GQWcr5gqOfgYRxD5C9RZypwJlyjPx35jUDejFWq4KADK3TqitHRWYyFF+m7P+2pMy3zn
         IT6KTHElFFrGiE3fSCjo19p1Ld8D378l5EdfJ/Z1jMThHKOCSTGtfDxvS3GR+7Dc60xd
         I3OtMRaODfOnT8MKjbpdbXbCxZRX0O/91d/dViY2oLxTBvc1GjSC6GaumZ0TpS5eL7Uw
         2Myw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627797; x=1799232597;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JCpTjsQjrRafDw2m72KPu8KqyHt0urNRY2yut8YdzQo=;
        b=wraBpr0sX1ottoQVWwIy0meJrTvkq7SfROA+Tv9sODlJyQCP7FfD/6G0X6zZ5kux30
         1r0xWt5W2gw4m5gdURFfVPjVnyAaIgF8pSDqDUaTDYnXHiga24jfGPy9KD4Rj+x/fb0b
         f3/fwyMP34xy3+Y0zX7xf3cEbSxr14SJDfdTaWTt2MbZEr9CkWmm3E1C01IYEVzDDjD4
         4MLABnevxMnbArsNYHEfggTKqAJ8nbfo3RTSBsh/Nu2+KqNqB/QBw7wjT9CwzuZcwLD5
         3lwX8m2AraWIHHoERgw5DORqn3qHjwZbPr6qHLAl4riq0R1urOEVRfuZINjgG7BKxQs2
         RtaQ==
X-Forwarded-Encrypted: i=1; AL+hErEkVgQKvJYMsr3jpFYWhHM4eQCanwWQuiJN1csmiI+tcpaB0v2bZonsYeEzivAiO8+dbAOWQ1T3lXo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYXoG+GMQQytKdRmVs3iWeWAkcj9lBOkTp9RPsEyTaxylo8w72
	+JiRx4EzlRnQxrukJSUT7NLLcHxXS9HO1I5HVBfi4jcnxHNWec0OBZyvoFKRQA==
X-Gm-Gg: AZFdTZf4o+wDsNhcKinU0Z+1TKeXAIvdhcy/5CzINhlEh1EMDcx6AhJAbYgR1q8n8b6
	mEozc2rj3h+Uo3adSIyh0OGiPGekS5InczB52XXxUfj/NShOpP9S/0bLTiocX7F1B3uiiZDNLoU
	ig/fWw6DNNt8HZHhs02ikow7K4i2tXP63NfoJRaWQfqVxOYsRYelaMAflG2AX8AglGpSG7CVahW
	QC+eRhDb2BXzg+AkLWbCZ7LkFBLfGIGI61kxlsvjn6sFhuX+rKQ5qH1WP6Cg25pOSKt3tCEkHX5
	fdyh1ADHidYRjh4iTinYzCZWLfyhNJoE7Y30259MXW+Mgbo0ZZyxuM29o0wy0VgGZu37UTjAKny
	gmH51cnf0oLSmFKLayzE+lXXHy9rZ+X0uq+mM6BW0dz/o/aZarvWMNwO8rjWBFDFoXmhKMcgD78
	u/PqIgAj3wHd8ote0S9a994+KnbJiEXuj4obl47j4ws/CnswTgxC72SpjKExuKUk7CBbTSFpNNq
	EJqNpE3exN2Al8E95cXiBIw7N4ysTjEZ2FS8KEQmGmY/Xvki1mXEFv5/eNP3QJqcI6MzPB25X8X
	KxEKbkJWysnuL4jMV4xuZ4VYxkapOuuMmTX+KbOO31OkvupVFZOKkBVPA2wXRVhc68psh7KOsPa
	ibmvCKg==
X-Received: by 2002:a05:6402:1ecf:b0:6d1:e364:414e with SMTP id 4fb4d7f45d1cf-6d2fcc61a03mr13016603a12.4.1798627796372;
        Wed, 30 Dec 2026 02:49:56 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d124ad6e32sm8045622a12.7.2026.12.30.02.49.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:49:56 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v5 4/5] usb: typec: qcom-pmic-typec: pdphy: turn the PHY off with RX
Date: Wed, 30 Dec 2026 15:49:52 +0500
Message-ID: <20261230120000.61001-2-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <3f0e7651-7067-487c-b775-52a2423ac9e9@linaro.org>
References: <20261228084245.50421-1-vladislav.poplavskiy2004@gmail.com> <20261228084245.50421-5-vladislav.poplavskiy2004@gmail.com> <3f0e7651-7067-487c-b775-52a2423ac9e9@linaro.org>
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

On 29/12/2026 12:52, Bryan O'Donoghue wrote:
> This is a change which is sneaking in under the radar. Capturing and
> acting on the result code of qcom_pmic_typec_pdphy_reset_off() is !=
> "turn the PHY off with RX"

I've left reset_off() unchanged in v6.

> This seems a bit suspicious to me but, I'll not comment further as I
> can't apply this to have a proper look.

pdphy_start() powers the PHY but leaves RX off. Enabling the PHY
there would start it before TCPM requests RX. The first
set_pd_rx(true) enables it and opens the frame filter.

I reproduced the failure on ec4bfec84a86. Patch 5/5 depended on
the separate CC debounce series. v6 includes both debounce patches
and drops my wakeup patch in favour of Rakesh's series.
