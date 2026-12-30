Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627794;
	b=RBuWogygU/VjFR7MVlUUo7+aJ/A7CINSyKTHB4zAbxe3QNhYWYm7EEyFvIvHdzlwZNyX
	 QGk5T6jMvQLtVg1SWtTIgaENAQpRnRuOn2ty6fH1iUl5z5vPpEYNF14sNVGtvk39K/kbp
	 aFVSfyGDAoUWjc8kW2Wgu5DmCMq4SiGH5K61YLelEytDYCsuYFxtgh6OtbITr+m2SgWE0
	 ADb4Tm3RFwOJ+K6ssc1llnJ/s+O5hOQv3b+WsJHETREneza4uDOU1qAeQVJCmRNbyUFEd
	 ScgVMKgf4vI8yI2LYM4uQnOJDEqZuSZIYGL5f3/pJkd7iKOr4lSdrkD1xHanWLIw1vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W9LR/1ZC8s+jnYhTOEKh1KbuGbfAxqapZbQHC9M/jgo=;
	b=GsyDg2QSZoPGvDbQln2ttPOmcCL7bXiVRysZu+lLuUF1B/moEwwTVGKiW4JzacYl7QJi
	 9zgeq0wl2ORp+978K51XAHZqMd+NgOk46sTSF6zmlfSl7IS0RXYJ81z7TI3egWXXQzieF
	 X7S0BbJ8c5xaslIs6Bo7Q/ZczM83HavHrh6rV0uSvSRigKWExKB6nmQ/8+9Vmk8oxSt/o
	 qAZQ9tkmt8YBNOqbaJS+E1TeFZkaK7nLnfRfBfV2MLWc6KmBULwpGHCP2U0BJiMestsfc
	 im8j6OpSXUn7HLBgAVc5gMFm7kHA88afru63SXl74u30+4eyxCLLh33wXaow7zlHlqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f8rg+OUj;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C576B606A335
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 10:49:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C576B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f8rg+OUj
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c56b64846dbso1268998966b.1
        for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 02:49:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627792; x=1799232592; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W9LR/1ZC8s+jnYhTOEKh1KbuGbfAxqapZbQHC9M/jgo=;
        b=f8rg+OUj/3Y3olYTBHtcmgMY73Bs8cHzugAfsIBJyPEMuO1G4ZtXva/fAYPoDNAok5
         6ie7kE4yVZHlzRDyTfVHgTJXwxsN5vaVYgW+0wQdcDQ3mVvG/MzU2A2PF1v/aiitYqja
         TxzZ6oYIr4vP9Ej384D8ee/mqxBEREgGqv3gUz325T7Pvk/MvLzGfy5LuZKhzQrgnDNi
         vcWn7kgrMJNQpH5Lw0i5OCYTbGovHO6w4hdkVJb0xDNwLoYiOgcbgs67WVyRL31brDhT
         v516+McEGnISrim9cS1oJutpmdap4h9Heip0BJwdcX7zuiDWMzM7Jbul5ymBKiVYss6H
         vtzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627792; x=1799232592;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W9LR/1ZC8s+jnYhTOEKh1KbuGbfAxqapZbQHC9M/jgo=;
        b=TcFFOmX7GqBqH114DZUkSyBDW6DF6bJZW59uDZbZgzjP65HOlN63u3hWVSeq883C8x
         3NEpSGwSH/eDBQvI/d8jMqd+cqfkKRccG1YO84MeCUCfbVP8rW8+7bg4Bf1c9JXpPLvl
         7oMAOL9x3dUpOYarOz07SFe/hNyajFRVJ3FdykQ3RlLamIzojv/pJbifPjxMb1+GPE/P
         ThJw7TkelsV5hUhao+MDAlQMRPq1jTGbTkhYPy2oOPdEctsH8gvj4Vu/K8iyN+7tKIRS
         Qm1uLNUNw1DyNdskfvuf33owJUiX6MD1aHKJe5JPZeCWK/qiPw6K4n7cpIDvRm9kXIA1
         4Aiw==
X-Forwarded-Encrypted: i=1; AL+hErFlmwoouCXc4FuyU0lYhBXUIR9jw+Ob5jdeIfabOf4IlWPo1URF5d/a+ucwd92lx9VjuYsGaK6m3a8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpnYwfAQoJDc/D1mJUqw4KOwXBShXaj/4quTTnRnEqeeUHRnPo
	ICXb6ZuWtM5D42v+pcbZ1VXNlQkymOGFsGsbAKRDhHgXoF8U71395fgrgWMpxA==
X-Gm-Gg: AZFdTZcJ3RnbZvewnh9aEXNHQFr8wSbiuEwp3P2ehjGC+OrTG9A7sUwFPVsm86bmsY+
	biRo6L1KpRFRpqIl3+oCfKEm0A1CNcM9Ls29HfgJn68i7pFjBPO2WT/8ZIggPogDSdU2S2LXTlz
	aNLlsH60y+2s4gMb9xQM6PzGn5vkSkkZDCUGZjIiq7vtoa2BENHOfIVQLgyM/AUXXkkhqPX9nNa
	bYjZSRfkZaeTd63FaHwUr1BNj9EgbSeCY1yl9Oi/AAtB+mOdlP3OIpIrfNaAkOxNNKgH1+NA06f
	1IpOlTtNgrp40vr18vTxvd0wy47A3o635lZ7wnjtV1ezpxh4w1dHiNjt2Y0vXUYgjAsMzyUQGNx
	+XYZdvEEd0Z0EsAxKwOw2xUbd/cMh00ka3Tn7Eoup6C+3ojM3sIy9dX+BZ54xh2cmdeJqxqQl3k
	U7miu3r2T0Xnp6r4RmbwU9mOPqwO2TTAuzLl6+5RKlmJBv3lfV4Kg00YTkAUXw783+FKeG5jfDw
	z2woWzmin9QuZby9XWzSsEZvKHIWKPpa4Ibz/Pqkc5nJIssXnWZKQ7fUkoCG7LzwDU87LRgQ3cz
	ZcY+aV4FEct2ONlwMklpXSl3K/oh5G9p9av02DAFBrCCMByCLGhgQ5TrypbRaKGhxn50wikR3F6
	fVh75vA==
X-Received: by 2002:a17:906:e111:10b0:c5a:9058:bf0a with SMTP id a640c23a62f3a-c5a9058bf88mr54467166b.23.1798627791891;
        Wed, 30 Dec 2026 02:49:51 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5a62b8a92bsm260916466b.85.2026.12.30.02.49.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:49:51 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v5 3/5] usb: typec: qcom-pmic-typec: start the PD PHY before the port
Date: Wed, 30 Dec 2026 15:49:47 +0500
Message-ID: <20261230120000.61001-1-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <c8ea5159-e68f-48fa-90bb-25238070ef17@linaro.org>
References: <20261228084245.50421-1-vladislav.poplavskiy2004@gmail.com> <20261228084245.50421-4-vladislav.poplavskiy2004@gmail.com> <c8ea5159-e68f-48fa-90bb-25238070ef17@linaro.org>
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

On 29/12/2026 12:38, Bryan O'Donoghue wrote:
> The second sentence still doesn't make sense. The Type-C IRQs can fire
> and signal tcpm_vbus_change() or tcpm_cc_change() ?

Yes. The port IRQ handler calls tcpm_cc_change() or tcpm_vbus_change().
If probe stalls after enabling those IRQs, the TCPM worker can finish
attachment and call set_pd_rx(true) before pdphy_start() resets the PHY.
I found this by inspection and haven't reproduced it on the tablet.

I'll put that path in the log in v6.
