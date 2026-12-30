Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627802;
	b=4KnhqKiEioAhRkrdABRtHIe/p6qVzOvq+GkMPHEYtJC3Gz/mLyRgL+pnEVs37HHBGksT
	 +iDPDR+qDi1Z2gyPxhKVUUNzlDRb1xBga6iWub/87hF+7ArtMl0v115LxRutHJkQi7/Gj
	 3BwfSRq+2APw4Qp59k57slOM+UAIgz0az1mOb/8RUKtiEdqyIEUv4Sf0n3SNm9cUkejYx
	 qGkoY0V56ffP99jcxpu2VTN25ctpz9mLGbBHPBG1undt3jE6F/2AXJKPkzeD1thiJ0xs9
	 tyHr7nAwhj4UYwC8+b+ZDcB/6E438NmpDfal8x+gunatt6ixbUpY5C7VUNA97ispNhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mBA1iCsZupE/xUo4MzAicHFDqb5iYQkz0HJs5HQ5C74=;
	b=buUxnV8erTDWEhBb3rJGKs27i4rnRaYZXyCPkxgL+YD38LUoOfs9JYgmT9x1q/SdXyNU
	 xcciRngaxARWiLCesBdYQwb20Guu2gz36IlQgHHYCw0Ij+3FOAcRRqPrdh/nwsnS4C6r3
	 oYWyFCoisHvQ1g/V3wolLMhtQqQaozMsBmI4d3jPrd+edyD/ZHTe5cc1OyC/pTdf4YBcq
	 /Qys2FGYuB/+unzUlTfkaRb1WR06X0oQQYrkZ/zrmg479SLf6SXKlY4xfYFr0cb4i7XAs
	 gSDQfDkE2ghIQtRZXg+2tR+5uKBA6qxZ+N5/pSyaQIR9fmhwcf/jcVcquhiW3DTJtYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T6CUOz+A;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93ED0606A683
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 10:50:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93ED0606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T6CUOz+A
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6ceed510723so7469893a12.0
        for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 02:50:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627801; x=1799232601; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mBA1iCsZupE/xUo4MzAicHFDqb5iYQkz0HJs5HQ5C74=;
        b=T6CUOz+AeDuMW94yzDH9OAPaOdDcYx9NwqNacWIXYr8/J/91rQFCKK1fqKvlzYYc6p
         74Zxiko8Mwq3eE7rf8MFoDJHYiqJqviMntu7JQodR7bAHvFQsh19NT7bmrzq+olpG6lU
         4GZbt61FHtmr1nQMqvAJkL4100BPzMQP808tROyhcVCiEdpOvHOKoIhm8ge9aa2F6D9O
         B/jW2QICbqbbpRVrbusyCCoUyWFBdkKam+rA6XZ/UNHpd8+AiZWDRD9GQRb+FEnZbWP6
         6VdBy9bFY5ihgbPe1nTINhpoeywS3lJHgfhchemnFFrGGqExmGfaDryiC+okQxTDah1t
         eVJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627801; x=1799232601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mBA1iCsZupE/xUo4MzAicHFDqb5iYQkz0HJs5HQ5C74=;
        b=jyt9vLKIU0/abldxrJYoYXUBovNvo9oe4lWvUVqR+vtgE4VS9tXqj9fOtEXM4H3DcD
         9q86qWosszxttmo7d4PAeZMZi673NcyQXu9kufHTxKfSzn7uJSolBZVTUFNTgH30Yl7I
         DgKD8yYcjHGw3ZtlFtE8jyKULpjrC+DwfetR35GpU0yjd67y8SKppHTzO/KeacUu9AA+
         H1N9dnfqmeq2STQoVUP65w4CQviLkoln48Q+2nLOtmRPSSuG9js+MwZJgaayZR7d0rPA
         TyhdLVITWRnMoOWPuRpJk5y0f6BN6FjK4iERNt8hFntJl7yWKBRWlEMJPPimMPxXcRfn
         mJlg==
X-Forwarded-Encrypted: i=1; AL+hErGwX1EYIS3rvOoVBumj2tnqIjrGruaYugxRaFJSItANSQQ1ozIP1q0R9xJk2utuhNsRfe4/ZfBCZVg=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6I0InjN/ADCuvaNdeqHbEQ72iUSx2jTNELPzJz7g5j45iAram
	9m/x5QRg41AgYL/qjPyBDKBpyToprZBTQN/0lnOAFu3CaD2XwwS03Qk0
X-Gm-Gg: AZFdTZdylyvYvodwrGRlVv+bchy77U6AEJyO/ym/HOomGi6Alb9TA/tc6ruM+8siG/w
	MVtCmv9LKlPlnkkRdK0K7AQ0xip/cDNzdOX5Tv2N8xMBA05AQZKl0Id9V9RZHrZRiJjy7tveDYC
	6yDzhaqmBkV7eoTI1s11UNXuF6IWLR/5pvUSfgJQEm4TPgcfmsXBneUa93QMYBY9g03UmJWv66G
	IUKcqMC7tO+MRtkLm6hfeXq05xUUpmDOKrJpPoZ7G9SL7tVhF7u1mkb7+Peikl+FGtoxUcAUHp4
	Rt3o4V2oFDDIYgkwY9dSgtO4tkP3bgTK7Xl5Lq9/yjaVU/YRZC4uCGy4QAHx3zod56HBfANe0Xp
	YzyR5NktNVDhXAkmk8rn9bg5IIvxMyTAOhP0p+yrWzcadyjPKX/kjxGzWOm4+hXgkCrLovyz7bP
	jWBR139Qiy1yW2l6R37cpSfRZdeceecTJOIWSKfGsOlAQJHCmrYGPTZ184bqEGW6+QcJw+trqxW
	sR2FjMZ384fl0tDdyvcEvKvAyTZD0HSGugejfg7oG855S3UjfPbiZZQPdXCU09S1Mtq0gSBOY0A
	149JL2TIlQ9XG+t/c0iq5NvBJxDw8SCSmxiIpS/KPCIPI10xB8LRLWyPTPGRCG0htjJdlP5Vhq1
	FyjT4WA==
X-Received: by 2002:a05:6402:2747:b0:6d5:e968:e11e with SMTP id 4fb4d7f45d1cf-6d5e968e2d1mr8681910a12.16.1798627800791;
        Wed, 30 Dec 2026 02:50:00 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d15ff4d300sm8832817a12.32.2026.12.30.02.49.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:50:00 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Subject: Re: [PATCH v2 2/2] usb: typec: qcom-pmic-typec: support waking system from USB events
Date: Wed, 30 Dec 2026 15:49:56 +0500
Message-ID: <20261230120000.61001-3-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261229-add_wakeup_support_pmic_typec-v2-2-12278a46ea38@oss.qualcomm.com>
References: <20261229-add_wakeup_support_pmic_typec-v2-0-12278a46ea38@oss.qualcomm.com> <20261229-add_wakeup_support_pmic_typec-v2-2-12278a46ea38@oss.qualcomm.com>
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

On 29/12/2026 10:15, Rakesh Kota wrote:
> Add support for marking the Type-C port as a wakeup source based on
> the new "wakeup-source" DT property, so VBUS and cable attach/detach
> events can wake the system from suspend.

I tested this on a Xiaomi Pad 6 (SM8250, PM8150B) on 7.3.8, with
wakeup-source in the Type-C node and my CC debounce and Hard Reset
fixes underneath.

Plugging or unplugging a charger woke it from s2idle in 8 of 8 tries,
and it charged at 9 V after every plug.

On three of the four unplugs I saw this after the port IRQ thread
ran and before qcom_pmic_typec_port_resume():

  geni_i2c 884000.i2c: error turning SE resources:-13

The FSA4480 is the only device on that bus. Could we defer the
CC and VBUS notifications to TCPM until the port resumes, while
keeping cable changes able to wake the system?
