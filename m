Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797552657;
	b=XaKziOP10RXh2nsllk0VnsFBwIyF83NetQBDedkmK47I0Q2qaPIm50ySDq3A0LQJLoz3
	 ofJgD1Q5rBzyNC3c6RXL3XdjK4vdAAv3MJ380vvv8zOtptjqGmGnm/CeYG1gPQsxhW0fU
	 h5KwhPXhxbe5pmDCK1xNSiECGYlE1iZZzFaZlFeHv2sqHsN9vPgKNA+by3tsTvG4AdW8J
	 YqF5ca+8EHPLJWdU3E7O1s9CHOojJH8V4O1jgFAuNK4arjs8UOhFbpzB5OvI41gjg+keA
	 41HU+ynmmsQD/ixQTIlwvweQmaZ24zAYgdupTqe31Wg1LFWlpo+/lpl2Cx4voNZBCIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797552657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=v8Y7f4Yp1mr0jHKW5Hr21TzbRm96rNvdmVjzobhi8eY=;
	b=t8pCHfkw5aHG3dk6R6ZqIcxF5f8XLqR9Te+bVHVPHU+VzjJQSHVk3sxxP7GQGvK/sErG
	 0LR0ZddIwqJxjgsV5xUCw4OBI6parrIqwnBdA98zNgMTCOHL0zLnOqcw2SpmhLNa3jgK+
	 vey8CrzB6zFKy40OojpSXMg7VTZftLuBSNOt79QNYW8yaCVJD6z406PjnVDGsbvEWWXH5
	 Emf1yIFkuTEDpONy4jFaYkQnHqx81rHhIOTunvJ/kOuWgtaQvX8QVL7a9VVra7dPdqa1F
	 7KYaN/WDbtyycNbnchAMeQ4UPF5zM6ChROk6UKTQ96i9Zte6dczJVGgTai/qZY/MFQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TaNVa5LG;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1867F606A334
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 00:10:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1867F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TaNVa5LG
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so786365e9.1
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 16:10:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797552655; x=1798157455; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=v8Y7f4Yp1mr0jHKW5Hr21TzbRm96rNvdmVjzobhi8eY=;
        b=TaNVa5LG8rMHhcIAuV8iB2M9XuEyJ2fVmzhjnFiaZPt9VRHvAp8EUdq+2GRfulUe2o
         kCRYnc3VjKXGRVWCTcLr66XcYYRdPjg/wqfn/r3kGrKphTrI2PBC3axtD222ST1QhOJL
         YPx2VDGmlHvkiYFBf5zWKu59PimbjdOz56Y1PN0mjyP0ONwiVBok5jutysHBc1L+AgVV
         1lmhot9lwT62P8gp371bsnEUFnsLvQaVyvBsIpeCUJN81G8+42o17ML6vcVv2LJ2A3na
         0rw8j1VWEPFeNmW5Q1DFz13hy7r2TnakY49yBt+mpkZj5L0/k9YNTSv3qP0PkrXdavJf
         30zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797552655; x=1798157455;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v8Y7f4Yp1mr0jHKW5Hr21TzbRm96rNvdmVjzobhi8eY=;
        b=fNP0cBiKS0xyev8TCfcMVDQHEbp3gVL7p/tGMKijFktpEWlOwN8csjz67jP6ManYHp
         JtDoEJ9BwVUlp3beU5n8bu7hc3wcGtc7fIXrA0+rPiaOXVd+/xk16ufbCRJUmlV7D+9e
         ohYzpZ9v23vngWj2+BLbJZDmCOvhgQiss6TzKfdkIoS/rr2sC69IpYUPsD0kkaigkCcJ
         1hOKnOQfHcZB2rC+5FkBdIXqk1cH40CSS7JTKXF3x0U37PegYrwiSrwGvngwVMhWlneK
         naDe1cWmwxvQHSgqkYxwq2C5CKJBo0RIfD8NkWMLkF1WSnoIZKPQ1DSMHbpGL1tLXkux
         S0PA==
X-Forwarded-Encrypted: i=1; AL+hErEE79vIVcaTGGyytolxZALsb6MuBJ7EwYoDt8NgPk2kpZGVNSOdhbMoPqlaQAxunn5ZhuOCYV1koGw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFM/+n0ll0l/CmB0r28DOLoVOFGNzrUTWLjuMs+ysgzQWBbjKWR
	+NtHvRz3Txj9ceuZB4Ppixsd7wsbfte6AEYt+bFfLOnIFLsaY+261DjKqjA8Ce1dQtQ=
X-Gm-Gg: AZFdTZdQGc5LGI55PvhHqzhorXFwF3OkPq6pdQ68RLxLfbCdlnxWUtQ0MQUDq1ENwXI
	ebKdgaWUp+Dr/xevOZK2MO5+Q7vj5nB5iwItpfbHzRaiQg71KDwE0MVRnlXkISgipDScJZnMNXu
	Io+kVTJhFeP49MFvLQ/iEstwGFw3HgoOxLPaM/8tIyW26ahvkEBqy6Y7ULlmVWn+JnuIWlEDEgC
	P2AC5X3A4r/iLMDbQA4puBxlfK3JNO1fKUUw6ugppGlrw9JOSmzjwbsCyX4wKs+Cj5PnUuLTR3l
	lFFYIjHX5v1VNndeSv8kzN8uuks0+HcnUCxl32nVmQ9d1S2sOlGR0osoVlzg2mJrvbZ/Oe45V0X
	Vwbs/B/KTaWtqvrcoJZVjE4ZuJ/yOlHrrw81oSx+c0gdFnxRo0j08IN/aUwsYs38CcA9/BDXf8G
	/MOc8cL0Kk3FKVcDHcnZheSWdyLYKxEq9kFVIs1Mn4hLsNj4/Tujyy6/L6C+3E/w1bQ/+dKasKN
	8q7DqybuzGgX4pY/cHA21QcVwg4vfcXUmIx/oWKWht1gDp23bC42h/cWdX2/CPCLChcC5gcM9aD
	jpObTKC/q2C7YvAthfbvDaT7stWTSXg2mqBddFJ24gjtIU2in1LO/v3wABslL5uz
X-Received: by 2002:a7b:c441:0:b0:4bc:231a:e655 with SMTP id 5b1f17b1804b1-4bd98fec3bamr77710155e9.5.1797552655431;
        Thu, 17 Dec 2026 16:10:55 -0800 (PST)
Received: from [192.168.0.167] ([109.76.163.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41cf49sm15047370f8f.43.2026.12.17.16.10.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 16:10:53 -0800 (PST)
Message-ID: <e437ea05-a3fc-44ae-a981-b88f66dc6ed7@linaro.org>
Date: Fri, 18 Dec 2026 00:10:52 +0000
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
Subject: Re: [PATCH v2] usb: typec: qcom-pmic-typec: wait for CC debounce in
 get_cc()
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
To: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, linux-usb@vger.kernel.org,
 linux-arm-msm@vger.kernel.org
References: <20261217115826.66055-1-vladislav.poplavskiy2004@gmail.com>
 <b187b1d1-abc0-421a-a96e-4625deef782c@linaro.org>
Content-Language: en-GB
In-Reply-To: <b187b1d1-abc0-421a-a96e-4625deef782c@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 18/12/2026 00:07, Bryan O'Donoghue wrote:
> +       regmap_read(pmic_typec_port->regmap,
> +                   pmic_typec_port->base + TYPEC_MISC_STATUS_REG,
> +                   &legacy_cable_stat);

Sorry yeah just threw that into an editor you get the idea - pull out 
the status regs on vbus or cc change - lets see if we can make sense of 
what's going on.

---
bod
