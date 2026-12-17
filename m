Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506875;
	b=PBuYp6VrxJBILbFFl9587BknX8qOmOqM2XbKvP2W5cIT16Ebg4Q1d4scUVgZxls73VPa
	 2BZAY6uIMRJCmtcs6qxgvn6ukgTIIe6b89/RSfrxNbl1PzVfj2TRA7pl693kr020OSJ4j
	 LTkgD/JSFSU+1LBGgASXFxEc116OBn9A8ARb62wlT6aRYkD+JjqgA/gqKcYemBmC/0eEM
	 ONQgUejHK1LaCE4MextIq1BsEyJRb0WRNl+tB0ile3YyRoCeV+jifLRXN+ayngrVvlose
	 YHZ1JPbjjZTGIaDiM5gPAg1yX0V1fqjfkdmQCfd5EngJ6CSWlA741Ez8Zh7A/GsCYGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506875;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=mJ0tMYB39pYv80Aari2Mwzr13PzSjMhSMawcpGwFsIw=;
	b=RO+5hT5UDBnlaJqWl/w0kirvYnUQx/oiNNh8z9sDbQLn0e+P83unpJuE9yBMQo6VXGTg
	 FQJ/+ig9MzI2+1ZRDoRjDbQO7hU/mmgtkEnIzPueDiPY4fmUv4SqyqRklRNx/jrG5bJNY
	 as88091Yf5p4i9tr+8TfKJ84xA1YPD/DHY1LY4OIqXbIG509P3ZvfKeCb1jnVlpnPoqGy
	 kiLExbHPpNQDwoxUYfYyEcwHYHTfcw3/TCMHOSqqgEfvplXOFoaIZLHHQwcEyayd98eWN
	 QoT++SfG7q4qn+O6pdDk6sEdvc+YxWqi6eLrisLy7+cpDQ4Q1MhIkMMPwbuhZUiBDdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mozo0A2p;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABDCC606A32C
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 11:27:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABDCC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mozo0A2p
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ecbcb9b17fso70453f8f.0
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 03:27:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797506873; x=1798111673; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mJ0tMYB39pYv80Aari2Mwzr13PzSjMhSMawcpGwFsIw=;
        b=mozo0A2pRE7sA4WHKyGwlTmw7830G4kB5gbIUBQNbYpfvK+JtRhc6cr/FjduQcWQuE
         kDkWH0BljRUWFz5VzdYvCW5GPhUecKhoWzlrCduXE70Z/QgKhIlOvwzT4EjVQZqr+ISg
         0F9IcyiGIY/L62qxu9MYqTZngtych6sgxmiciS1/Z5PK7Zs4mXxgZVQ+Xk0y5mEchCbG
         q7FDLRBLyFs752CV6+mNibWC2qjNkBkJaOoiWcPHu+A0NZA+PI7JH9R993nQWPrsshrt
         d0gDhmAIPCpaeWXkkC8DrOnlTGTzZUnIy0y2Oc/HMLe4FG5i4DEbQzxYks6xnjRuFuBD
         aJGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506873; x=1798111673;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mJ0tMYB39pYv80Aari2Mwzr13PzSjMhSMawcpGwFsIw=;
        b=h7Vfz1ZKdkO407R7d+ETR4L1Cr3P9716QD245ZcMomavTGfcotnO5yPK/sogGm9wbU
         rLTGnn7m6APtQoEmv3LaSBLXZ8uhVCOAGco6X1dBmy20Rr5LLwTDZTvs4Qt6DLuzVCnJ
         a3uSsikB2L/FB2tbOVhwdXGj4ojTHXMc2C9BhXwYj2iYxOzGtMTOPKwdESqdzBjcY94N
         W7IaVdLb8czoVSH1rUu4WqmTyS1GZceAGlEQZKaP3vh1Xb9hRn1owa8aHGXbX0gs8Im2
         8FtYWWyETClrJ3tZj9cHcGEuLJhEvVf8dfWDWFmggggZmiqE7EIhVFB74AxFSIzFi9b9
         Tn4A==
X-Forwarded-Encrypted: i=1; AL+hErE1tgUwf78YWhv3XOpFMPbDikNBgSjBtjKClaY37R/rG4OzKJWs+xeeA2NROM4vU4CFCE9JMjx7Pto=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuqiuSo+c9FpJEWDst3rifflXXkEIw1pKJgdY2dE1uTnObloXl
	093IKIOJw+ydIew/vhLxpADV3y2R9mZCP3Z4+cbScvH/Ol8CR2ZHL2Oe
X-Gm-Gg: AZFdTZfcQ/4jJ6SbYRlycMQ8XJJ7dawNQxEcR2KE4ZfpzWh12SD2v3Vj2XvKBlDUF32
	rxC/OfkQcE3jwqlUhvd6I4v1pYtxGR2iMuv11/X5opM8mlaP23vQoAFPXX/st7VCVYLAtSDrW4q
	9lm3GiNqk7MZPlkSmTGFEaOOQbp4vpwdw6EEOHME+Fw6KJkoP575YFQyXf77BmHaSkyLoj3iN5h
	+3lMNHOx7eFMNNqPcRLYE9UARi6HTwm7NYgd438T0emi4ncX+VXXW3bNrvoIN30xS66xcIjUBCp
	SAMnLHVn5mZ0ipUPkxIFe3a5d8APtrmYnC7YNDYaVzJWo+Cpue5LZWu3AJ0X1CRBlpVbwG4orjm
	yyb5TVANYBeh49Wb9xNgtWSDN+0CvRhgXAEFDOKnoElcmqgN7x98U45xfpEK5g4X8j8/greRhBP
	1YZ9MuiIeenNFFjF4KPboawHDZF9d0LEH/U+L5YohqAGS3vfVE3tGHgheVI6w520D8Jw4IoOqnZ
	0RloXLRefDrQSXT3YMMIiu412lBO3BoyDiIFMl9QHxhsrBsQKa/NZWWFJfvACj6QZbWnMjvwxG8
	USusLZBr12QC+dhFa0kxLBrtkbV3ymyAIBscunJc6mURDtYVr36eBYGJjQz/VVc=
X-Received: by 2002:a05:6000:2882:b0:4a5:ba8b:e00e with SMTP id ffacd0b85a97d-4ec1e800ee8mr2728575f8f.45.1797506872834;
        Thu, 17 Dec 2026 03:27:52 -0800 (PST)
Received: from foxbook (bfj127.neoplus.adsl.tpnet.pl. [83.28.47.127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb639015a1sm7038203f8f.25.2026.12.17.03.27.51
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Thu, 17 Dec 2026 03:27:52 -0800 (PST)
Date: Thu, 17 Dec 2026 12:28:01 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: "Neronin, Niklas" <niklas.neronin@linux.intel.com>
Cc: Philipp Plocke <philipp.plocke@delta4.net>, Mathias Nyman
 <mathias.nyman@linux.intel.com>, Mario Limonciello <superm1@kernel.org>,
 Augusto Caringi <acaringi@redhat.com>, linux-usb@vger.kernel.org,
 rishabh.jain1198@gmail.com, gregkh@linuxfoundation.org
Subject: Re: [REGRESSION] xhci: poweroff warm-reboots on AMD B550/Cezanne
 since "usb: pci-quirks: always assert xHCI OS ownership"
Message-ID: <20261217122801.636af6bb.michal.pecio@gmail.com>
In-Reply-To: <cb2bc04d-0536-4569-86d9-7b985e87c64b@linux.intel.com>
References: <274036b0-4913-4082-a548-da9d9289ef1a@delta4.net>
	<20261211194613.1558106-1-acaringi@redhat.com>
	<e40869c6-cc42-4175-983e-79527f888f82@kernel.org>
	<4e8058ec-8e92-416a-a253-22b1835f79ae@delta4.net>
	<01d8b575-51d8-4783-b5bb-27a5e40422c8@kernel.org>
	<32b7eebd-df52-42d3-9edd-c01ced6ad5ea@delta4.net>
	<45971b55-6e2f-4f9c-9abd-d3911777fa76@kernel.org>
	<b423eeb5-c8c4-4c48-806f-29b5a2a5a76d@delta4.net>
	<83d130ff-0bdb-4961-821d-5c70cf126282@linux.intel.com>
	<c915206b-8c5d-4059-9191-5e4dfc9f4c5d@delta4.net>
	<5163ddbe-9578-410f-b187-a2a4e8ee8ff2@linux.intel.com>
	<eabf6d9b-4c77-4562-909a-86bba1cc41a3@delta4.net>
	<cb2bc04d-0536-4569-86d9-7b985e87c64b@linux.intel.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 17 Dec 2026 12:39:46 +0200, Neronin, Niklas wrote:
> Could you test one more thing? This checks whether firmware reacts
> to OS Owned already at boot, or only looks at it when entering S5.

That's not exactly what this patch tests and we have already tried
clearing OS-Owned in xhci_shutdown(), but without touching USBCTLSTS.
The patch is still worth trying, even for its side effect of logging
the state of USBCTLSTS registers at shutdown.

Another possibly interesting test would be to see what happens if we
set OS-Owned and then immediately write the original value back and
thus clear the bit, long time before shutting down. If, by any miracle,
this turns out to work, maybe we could get away with setting the bit
on suspend and clearing it on resume.

And I don't understand how unbinding the driver makes any difference. 
What happens then that doesn't happen during shutdown? Is it just
a matter of timing (see above)?

Regards,
Michal
