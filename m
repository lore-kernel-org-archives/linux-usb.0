Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798547906;
	b=nOuhKqB1rJ7tFaJV/uW1ny5yDdzc395unu52N/TjhqqnuxMSgUT7I3XOA2igmMQpXDyc
	 BunakJmCVCofCZZbWVrTeufRWnqIQStfOQPySwrzLtayQbpA2xRcYONPyJnKV0trFNhPo
	 dNUB5y7oRY2lpLPivcf6estFm1v/AGufwHpWQf9gc5ErC26zt924tQAUv+ot32ghX/RYs
	 rEIyR1xXpLcA8IVpO2cQeXrKjeD+uiL/MhzCULFjL3aC2/4nQUBSWlSSHwexpBY2XFwf1
	 BYwZE+BUngbaKtE2FvKfME6KrZuEzlhdoZL+sIx6omAjNNtM6uM/otSbVAn+cUOY3eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798547906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=7A1dVfn65k/KW83K0hOQgJf8DbOCXEXkJuhLRLJ0xjY=;
	b=3fcCw1/geyOmb0xpXNI1TFDVY6JQgLhdpxmXONrYRYxrSq3sXYjNZN9BR+emguruys7F
	 /uN6+NRiTDai9DmeMj6pY+w0XUR6oIABwjSVgxJ6Ucg+LRGYdS+4mH3x/i4UxQpHx+o9O
	 H5ZM4PM+ImPO9XDuaf2fY96yNYOzRVUd5ZQVib7ZqOinNWhL6ZhTdJya7V+iCFwp3icxX
	 4SEwOW3pQIrNbuiwwTHttFS0EyYXUwNMdEVF4wpZw4aSyCMuk5UoOa9PkaYnvtQ8ePRw4
	 1MAi3Xi8OZlH1bOYn34H/uYoYg0MQAN3wV0sCpOWKrTPErCkQOk6kjtXFFh5n7UfO3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aRkP3tv8;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08C0D606A330
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 12:38:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08C0D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aRkP3tv8
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4f154008758so2832946f8f.0
        for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 04:38:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798547904; x=1799152704; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7A1dVfn65k/KW83K0hOQgJf8DbOCXEXkJuhLRLJ0xjY=;
        b=aRkP3tv8fC7AGRXgn5x+9KTThdfj2+QtnNan43JZp3CNO0Wd+Kx8DtOunLzX8Fn9bL
         iDAUB15WyLp86vRdF9zYT63Ex1zbzRZfoe7GFyMcTVOyJi6R2/jIHo4B8iB4S60ibT5e
         ocs259xoF411rKDC11/DHEl41EMcvR+KgVDr6BGbXxAvBOj8fmFeGVvMcgv7LQcm7XH/
         TKNaRGYeq/UzksYupIohYKLFY6xg3oMmcADE9n6InayngvWG6iddeR2rU75pywxZyk8A
         aaK0f+du7Vl/ppRE5cxMtik1QVsGEC+wFMmYw+Ujcdi5E124dik+I2nWDdS8NDwlwcYa
         11Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798547904; x=1799152704;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7A1dVfn65k/KW83K0hOQgJf8DbOCXEXkJuhLRLJ0xjY=;
        b=fJliOh0FU3HMICfSjDTAKySTnP18zG5Buk5aRnoIYeI658ET6v0OE2DUDgKoghXIol
         M1Xd+QZlwqu796cBMCY491E6zk3ec3iQ+pmEbwAQr52d0sP2L189MjJUABn4EkjbiFkZ
         h3gxW894VA5TdZU9JG/QyJlxrtGo9eVGjtNuHeyjhDb2ujzhdbv1gx988pWZSl1fiVbe
         oQAZGy6ToDOW/aECxey/L6w9TfIrJ9BctVj0H+yuL0P4jrQvxIQXamPRE8vKRM6DQbbz
         54iYYUX82maDyRHzR/696cTiIY4TXQzE5OeV+e2iMre1qZBhxBLVPaGW6nM4WZlTAvcb
         ruWQ==
X-Forwarded-Encrypted: i=1; AL+hErG8Ik6v9u76tiNFoLW2XXBPS5nc6Vi05J9OtZHbvRkrZ91Z/fOjXz8Y2DMyYKULk+MoVWJCaDf9SWI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpAoBNdQbUNIt+O4YK5oDYPyGEqMWU7XCl8mPLonIdsKdMMY1a
	XXKDPenJbua1G5zbYa8thMlx0XvCNdO6ecId56GPNrSHbKg/v4mTREBaMoCd5ToVTEk=
X-Gm-Gg: AZFdTZdzoFkigVaUIbOP8lv0vuQR3H0/S3XTOcE/XS2B6/yH6RL4FT9Auldyynrhpu2
	QM/lplCpyKjexXZFthr47InuqgZVrpVgGo9IHv1QHeG3HzOIixmlIHCNOJLpXplotKrzJ3Vdx34
	xC1SzAlmMdSN/lIjISCirJGoPMX5BXggAAzyVFt5Pmg5N6FbDK/KCnuQVFSWOIyHXIQiNiRPyMg
	uAPotAzlwp+1+X73mMNEaWNp05l4of5myGmRdG7/EWtOubUaxiZllbs+GKNGY5wEAUaKriGdWVl
	y0g3duXBbR+ZfBscrAwtpoIx9cfuM8/JQwKO+4IIOwkcaoJ0qqYkqmBHCMCYVPwZBHoKAx1wWEF
	z4UzmMEBvkNTNnggi0BRz2mjYvZW9yvM4GIxmbV49AT62Zv6kOvNvgbn/CJn0Kxy+btzNoP3Uon
	AD4Sb0SJUyL2/aiYfteZhOZIo7aV+6FtubjCaekMzFK9fR5J5LitFIF3Ove6Y7lS9HyTeim08Ye
	/SS6EQRs8b+eHy+Cn6MpGHZ46VfnKJCEHjCFSn6g14vG2j2/XvWTIZp/maAMBM3uuVXD4YsFyPd
	8M/WFiOfoWt6PTDkcmuU5eYa0bC1SwMEOa7DSuAwTS7yOELcnWR8Sput504EBC0H
X-Received: by 2002:a05:6000:1862:b0:4f1:53ab:1c66 with SMTP id ffacd0b85a97d-4f1670aeed5mr13304974f8f.1.1798547904326;
        Tue, 29 Dec 2026 04:38:24 -0800 (PST)
Received: from [192.168.0.167] ([109.77.140.252])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a588sm33033421f8f.5.2026.12.29.04.38.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 04:38:23 -0800 (PST)
Message-ID: <c8ea5159-e68f-48fa-90bb-25238070ef17@linaro.org>
Date: Tue, 29 Dec 2026 12:38:23 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 3/5] usb: typec: qcom-pmic-typec: start the PD PHY
 before the port
To: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, linux-usb@vger.kernel.org,
 linux-arm-msm@vger.kernel.org
References: <20261228084245.50421-1-vladislav.poplavskiy2004@gmail.com>
 <20261228084245.50421-4-vladislav.poplavskiy2004@gmail.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261228084245.50421-4-vladislav.poplavskiy2004@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 28/12/2026 08:43, Vladislav Poplavskiy wrote:
> probe() enables the port interrupts before it starts the PD PHY. If a
> cable is already attached, TCPM can enable RX first and
> qcom_pmic_typec_pdphy_start() then resets the PHY under it.

The second sentence still doesn't make sense. The Type-C IRQs can fire 
and signal tcpm_vbus_change() or tcpm_cc_change() ? I mean that's the 
conclusion I draw from the code change but, that's not what the log says 
so..

> Start the PHY before enabling the port interrupts. Stop them in the
> reverse order.

---
bod
