Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.26.158.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087330;
	b=vyPGPa0RqYHIf+P0j474Xti9m3cVzRWZxfkKkFqSqk/ImbBMrF5/dGmicNdBfGlV2ZDD
	 qgADL6yKoOAfc8K6hFPZhwXb/oj87ijDcSr7QBnl1N4pxDctrJW3kpZzd7yK7s0Df8P1Z
	 HI0e7//+LOyuqHn5IRLTrAcZp4cF1mxprpCQniaBWMTEYXi615urZz5XYk25sfXPVm+2e
	 PaLo+RbrymYNA1iEUsb5g8sHNvQ8t+GkUjyzso46ErLNauTtpQGwMcNbbZRPugT+iQSAR
	 zPMmmAodxzdFj0PSHMqT7VajZo0cyWcTa2U87s8n0EcAsYdc7erq2qK8TR/JJuNiMzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087330;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=3sYafN2Yn5G0AUGt3HVLS+n+IEw5gSIx8DcICtfBQJ0=;
	b=IWbFBZkxCxhHewy/2wbYiYPMXeUNOIsAl7i7ZoBqkDIlJlkC/ZbuN0id1QO1s8U+4hzc
	 Z4uo7TaRzoS2wzAJftSaTTNXroNSg6TXZ/SLIlkJITd+Rbty8tafYVrLGsidZv84iEFwT
	 9nxiiifRUmTGDJAH7ntWOUr2/byQp9QAdhDKGPpW4bR5Dv5bZpZbr1ltVj/tv685F8mSG
	 tIir//dGrkxvfK+g+a6zmS264tLUgE1A+pmmSkq7mrZX4at8lt8pT4ibuYdOUmxaFVDAB
	 OU/UpQJn6hGfbgWthDodsrHwnOkEPQoqEJTblxciPlmGFc8Z7FPGqXpnA/vLnVBodKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=delta4.net;
	spf=pass smtp.mailfrom=delta4.net;
	dkim=pass header.d=delta4.net header.i=@delta4.net header.a=rsa-sha256 header.s=dkim header.b=qzS7nLG7;
	arc=none smtp.remote-ip=193.26.158.167
Received: from mail.delta4.net (mail.delta4.net [193.26.158.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4121606A686
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 14:55:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4121606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=delta4.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=delta4.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=delta4.net header.i=@delta4.net header.a=rsa-sha256 header.s=dkim header.b=qzS7nLG7
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9BD5161C58;
	Sat, 12 Dec 2026 15:55:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=delta4.net; s=dkim;
	t=1797087326; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references:autocrypt;
	bh=3sYafN2Yn5G0AUGt3HVLS+n+IEw5gSIx8DcICtfBQJ0=;
	b=qzS7nLG7YhdJbjGq4MvMtSCMTxT3h9hssh+HEv7CtOmDqzJ9H13bWwCuLSEqhQpHmwM27R
	QloL0UtPAh4ZZJ0h9MzZ1u4CgCB3ui1A6Msw9ZqHzTjsPlWNULzAhq3Dn8erejbwVTNLHW
	ccTbT1q94wl8+r5FsDGmXbiXJRR98zTdt3tROS30CA0/P1S/h5MJJKCWdvpJKgjusoYOFM
	oTn2uec6QnVe86yRCe2MES19Nu+4PiUVyXYGLaBWIgizikL21ObiAgK/478M1Q9G3CGLBF
	q5dldOGiSD5ejGyHIIRhyJvlCv5x46EDAY/C6ki9T4RHWm43V5+g71DIlSduDA==
Message-ID: <4e8058ec-8e92-416a-a253-22b1835f79ae@delta4.net>
Date: Sat, 12 Dec 2026 15:55:22 +0100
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
Subject: Re: [REGRESSION] xhci: poweroff warm-reboots on AMD B550/Cezanne
 since "usb: pci-quirks: always assert xHCI OS ownership"
To: Mario Limonciello <superm1@kernel.org>,
 Augusto Caringi <acaringi@redhat.com>, linux-usb@vger.kernel.org
Cc: mathias.nyman@linux.intel.com, rishabh.jain1198@gmail.com,
 gregkh@linuxfoundation.org
References: <274036b0-4913-4082-a548-da9d9289ef1a@delta4.net>
 <20261211194613.1558106-1-acaringi@redhat.com>
 <e40869c6-cc42-4175-983e-79527f888f82@kernel.org>
Content-Language: en-US
From: Philipp Plocke <philipp.plocke@delta4.net>
Autocrypt: addr=philipp.plocke@delta4.net; keydata=
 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
 u3N7n07B
In-Reply-To: <e40869c6-cc42-4175-983e-79527f888f82@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Mario,

thanks for the patch. I tested it on top of v7.4-rc6 on the affected
machine (ASUS TUF GAMING B550-PLUS, the board mentioned in your commit
message). Unfortunately it does not help here:

   Run  Action    Result                        Reset reason
   ---  --------  ----------------------------  ------------
   M1   poweroff  resets and boots again        0x00200800
   M2   poweroff  resets and boots again        0x00200800
   M3   reboot    normal reboot                 0x00080800

(0x00200800 = "ACPI power state transition occurred",
  0x00080800 = "software wrote 0x6 to reset control register 0xCF9")

Boot and USB are fine with the patch: all three xHCI controllers
(01:00.0, 06:00.3, 06:00.4) come up and all USB devices are present.

So the result is the same as with plain v7.4-rc6. Reverting the 6.12.y
backport 1ea683080998 on top of 6.12.120 did fix it here (two clean
power-offs, see my first report), and so does unbinding only the
chipset controller 0000:01:00.0 before poweroff.

I can test a revert of 555040535119 on top of v7.4-rc6, or any other
patch or debug build, if that helps.

Thanks,
Philipp
