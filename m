Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796161810;
	b=2SFEA8hArhEZNKRJawDqnXSSuyA8bP5QR+Pamtk+C8yw/htRp/7YgAk87XQJeEvbmoQR
	 xeFChQN8B9i2KPvDYiD8IS/QFJzMbkPP66NSPWanbOKL+i4GPz5xhOrLA/ldF6OIk/Ttp
	 Q5y+2IEC6uy/5VC0IJEOayXUcz+u/hOzqDpimtIdMHDtmjMorqyHnInzChudZf6JMbEpY
	 FvUAFYE1xQX1v5gA7c7kMUYKjNfPE/YlAgiAJDfZxmteJ//72vq2TvWchbZkCC7fXOVlF
	 PtyqS8l/mRsX7yEW4KJuX4meawh0+r6XB6VarJ8/apVQQNRAdlfzfO4xnC4mJkN9luA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796161810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ShnZO6QUAo9yVV8LqbqpTWCCGXAQuijz4IV5besOC2Q=;
	b=UHVDttrFt5ZhcJWifHx8V7gcLy/CbkvfKrQ54IqwZ77l5J1BvYI9jajMBn+DAYzRmvba
	 GKxBnoQmZLQ7DKsLz7sN3fuAaMPffXeAc/lTW4WHgkKsMRHkOYfMdUbpQjVsltFx5S0Kq
	 Fqqg09m9IWfAxFv1A7TLQ+hpPY3tdbHlmXxOMHIsIuy84Ga28SZnwsJh2QeIRgbQqIN/6
	 xp1FLHgTTrlDZ6uEBJ77guIPrUz7AAbUBD6cxJNdzbjYwEIWVVkak/qhI2oa0yE/YBIOJ
	 eoV/AhLxsBGJjx2HIGjU0gDc10tA6nzDcJjAamZ7edZXwlhYq/jgGKdY/DWRG8E31kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KxxYGlfj;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79EB1606A320
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 21:50:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79EB1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KxxYGlfj
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so110694015e9.2
        for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 13:50:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796161809; x=1796766609; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ShnZO6QUAo9yVV8LqbqpTWCCGXAQuijz4IV5besOC2Q=;
        b=KxxYGlfjKHfDtwnVA6vDwytyD9VLL+WnX6WzryZuAqavR+QEFHl3XCU/WHfPHa0aTh
         cD6KvYZZH0xjbWie+J7Y8NCrViR/Jq13szS7UX87AWjXcpDQDqKiXjeVa5XZUcBOqBAX
         w9viLrDSnecD7PHyg4ixryIitXpXMQz50TajfvTFr33CvXAbJwZjfQDHM2J6jyUaTEH5
         kobKNuwnS2P/GU2a5G6ujzeUVA7pG73ZCh0Wu7dlf79nT60zzTNzLEV1kcsSUBuZWcNM
         uWh5vo4dMTttqqhYH9zpkPVQBfGTQrG741goqRAR6vWWLY1rVq+/WkeNAVnkF/1KGQnz
         dA/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796161809; x=1796766609;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ShnZO6QUAo9yVV8LqbqpTWCCGXAQuijz4IV5besOC2Q=;
        b=VOtNj4GCmf5yoFCQ0BBcc6xbk1zzKig6GEq2gF4j1BeJC5/gjLadN60pTQkpOgJt2g
         Wpxbml0pPq6Iet80u1JNUm0Pdv4LLU2Re9xUbb4fNkaOAh/FhiFn5D60SgzEqbLOqzBg
         ndE3V6dS01C81wVYxLpZhYzeuo6AXwbNxomWfrp9K0sTEHLOpZnQaGNVW7Ri/2luM802
         MoxJQUVf7/QK3EHrzWmsVsxILrHWBKWOhddLaGwlUGc/UUULzb+Bo2LT/wsMdGa8RGJX
         HQ0ZTu/ZWL2Iu1ugjYnLq5UBo0SjVxjCe4Qma7O2bbcdpceJ9PDOMrykg02hyePiKMgQ
         p9pQ==
X-Forwarded-Encrypted: i=1; AL+hErEDro09glP2tlqdGw2ip3QG2wLNCLKqDSw7dfEJZRWwAtWUmj3ajVLLNQKgcYra+BZL2HgnK7dDpak=@vger.kernel.org
X-Gm-Message-State: APuU4Z8zdncMw4dXrvkjzVCBJq3ry9lfzWdvchjtp5KcKRM//rspuPRS
	DaIy76JyH+LaM/vlQYnBaNRJ5wk7B+YLnGXSL+KTHyLLV8HFpXWJHj2J
X-Gm-Gg: AZFdTZe4F40e0Xn4fJqD83EQyO/UCOGKYF5QLbKyOt/mKrRrJSZ4izrcFS7s4GS2Od+
	g71B3ohW7J6HPwHbvgyd5fvPi5++QUy9YuvwT0iJVCkGXpOlx8P+aj1srTMQHok733y5YjHPoVn
	ERfyuGiw/w3HXLvwqPTbcR/dhZdQUyXoKj+3ijASPUdWWBpdH7MVcndCN4tXjEaX5LKUQqUJmqT
	F/x+kHGycseIuLNHntI+JkwndVwxWB8zOSzj8Xdiw+8HGF/srnC0eRaraH8o71mdeM1nvegixoU
	lQJ+lReWHoLlVBbMOaUEBJap1pCpQh/DI81KQu1UQ9aUnHrFAZWWT8k8Z38CiKOm7pukN4wvNp4
	i43csEEN0DCXfW543eQOsxclDuZKMEiAqg41IZigr46Z/fanAriA/QVGd7F++5tBFOAzDuyFNwp
	mNgJQYpSFCoj8yu+bt2vFVhVaO0eV9KNhqoqIkDPsFuKkQMtrpU2RCUvryP+DzteHIzLWhfcPEz
	uwJfpMLR+mJf9BMNRjgKeoFZ9iNLWm8yFEhaCOLwX/0GU6avqfvRdK2Y+b/G42cfMwBdQOBkC6K
	MHlGQPxid5un2jUkIzOEThGQLdI6tzWOrOSjLg==
X-Received: by 2002:a05:600c:64c8:b0:4bb:6848:d433 with SMTP id 5b1f17b1804b1-4bb8881d141mr724154915e9.26.1796161808855;
        Tue, 01 Dec 2026 13:50:08 -0800 (PST)
Received: from foxbook (bfj60.neoplus.adsl.tpnet.pl. [83.28.47.60])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884ab091sm1411313915e9.11.2026.12.01.13.50.08
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Tue, 01 Dec 2026 13:50:08 -0800 (PST)
Date: Tue, 1 Dec 2026 22:50:12 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Munique Feitoza <muniquefeitoz4@gmail.com>
Cc: Mathias Nyman <mathias.nyman@intel.com>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] xhci: pci: Reset AMD 500-series (0x43ec) xHCI
 controller on resume
Message-ID: <20261201225012.35ce8d72.michal.pecio@gmail.com>
In-Reply-To: <179614798712.33165.6390246372882963885@gmail.com>
References: <179614798712.33165.6390246372882963885@gmail.com>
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

On Tue, 01 Dec 2026 14:59:47 -0300, Munique Feitoza wrote:
> On an AMD A520 chipset USB 3.1 xHCI controller (1022:43ec, subsystem
> 1b21:1142), resuming from s2idle fails Controller Restore State (CMD_CRS)
> with USBSTS 0x411 (STS_SRE | STS_HALT), forcing a controller
> reinitialization:
> 
>   xhci_hcd 0000:02:00.0: xHC error in resume, USBSTS 0x411, Reinit
> 
> Add XHCI_RESET_ON_RESUME for PCI_DEVICE_ID_AMD_500_SERIES_XHCI (0x43ec)
> so xhci_resume() performs a clean host controller reset directly instead
> of failing CMD_CRS first.

That makes little difference besides reducing log noise.

Can we know that no such chip is able to resume properly and this
change won't break systems which work?

Please check if commit 555040535119 (in mainline since v7.4-rc4)
solves this - it has fixed similar issues on other AMD chipsets.

Regards,
Michal
