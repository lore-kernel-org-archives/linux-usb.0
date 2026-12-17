Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516290;
	b=Dff4tdJxbRG+/gGJjDJe3JfeSTxNE8lApk/uSiM0639fVBkkMoCkGMEREaQo5ynpELeq
	 VUugC0R87e/IpBD0O1U+xiDa8eNw3s5K88PozJSyRucdZG+LHkBeQyTnYELLVFyPlzxec
	 G2krlJWxsckiMvefR8mb0FkaYuwi8al9MUZGBgDrB0pijPfrLNOQpsXacJxvca08YtIBy
	 w+6GApGmkGrcnoQPvUcSmLjYG2kaL+XFaGTiVq0LYH4+o4/Ho8WkI+34MuI/zgE5UffVa
	 GrYoaIEKGb0ikoVeMhbbRysOUUT+7Hj5PPW7xsJnPf5rO+v2xkILul0WG8fKFDwxgXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rJ2l5wdyRzlrAEE/nzITrbrFudq/l57/RjaJyU20llU=;
	b=T3gSfkKtwvg4/IVKhf+gape6EaGDPXY7n3BMSmGLMopOOD285lz0mjQ3Dr5Q5hoSii44
	 fQ0I68r3c65LXZtgoo5+X624pbwfv0vOOdvJ8wCkY09wGMDva9+uYcArP+pefm5DAKybg
	 EyGg5J0b6yvX9yF62C9+3SDlH6K8RYIVHYlE9E+vYktOhjN4+yCYJPzIZoYfo/9AWUQTu
	 DTXZYPWWa8C6fcmZ7qEC5zcZ0ct3Dze+j+4W+tQ8GEXoGmMSS+Lp0uqSCaEMhW8UkP+MK
	 TIg/uv+0v8dEn+vuK/sT9j3s8H8hHERPb71g9o6hlWFZnBoWnsZF4U2EzDlDXDHkuRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hBvYE/sv";
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F27DD606A32C
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 14:04:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F27DD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hBvYE/sv
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8dfbecb6b2eso348825b3a.3
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 06:04:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797516289; x=1798121089; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rJ2l5wdyRzlrAEE/nzITrbrFudq/l57/RjaJyU20llU=;
        b=hBvYE/svQQeehfn5HRI0kqoghmGY1KQACxjU+qLNpW9FwJuYbOFfKlx/x9nTeN8+js
         NqGfc+c0xL4Qiq5eszWYHz+F7MsFA5/0/2bDoC5vd8mcqgLE6NAibYkO9DYBOAsqpzJf
         F31XxKOUTI34jx7DPfQ7FJHsjI8yA3pue7pfdwyK0v3DRHHOJowcGdlHi600Y7Yj5ehk
         t9lNoTwEgHfblV18Cv9S8vIG0KVxOW4mlgXVqePEdbBp5GVOgbUgf8JhF5BeYsyXG/sv
         0Vovi9v86KGGWUnxqdVBwFswDhS7I7eTaEZ83SyQ7HEY1nDzL6UCdlrMaNEXribTbBkM
         ak4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797516289; x=1798121089;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rJ2l5wdyRzlrAEE/nzITrbrFudq/l57/RjaJyU20llU=;
        b=BTtVVyTOEMgEFLkHEAVVe4gEvmlXgExO/QBlmejcpvA8q/8ZZj0mAFw6BPp+Oxuc0D
         q3RDfT0nnuoP2EYhjPiTX5jT9ThXEacfYcWqcp9tP4wGwXYnzE+qfKgzCfOfgTV8YPIN
         xc0E5HCi7iia5i+TH+mzlimCwar2tz+9H+G57bGUqUUaFVx3PN8Icc+wl9jS0CsOkev8
         R9Pl5uA/SeKc7qmSrLXPBandxWgNYqojLR8ViDhbNzmgUFDcdbaWVrUetP8r+TgJwbFX
         3BepllvSLQSZwxXK8/TNrPh4PvUzu8CVChkR2Q5AxoQQhfEsZYUj7/TqKzsINWu4Qaig
         1Pfw==
X-Gm-Message-State: AB4q+uHZhfeIO63WJuNProPSClsaW+ITDbjEdFAoy+PkrkFpW2M/KkzQ
	4CGkATyQjfbJKm3nO5AicJB3QdyEDDXT4LlARjr8dYkDz2hgBfdtBTBR
X-Gm-Gg: AZFdTZdC42/oQXwH3VxTROx9nNlXgmBGjR3Ck/0Rx/XzdWNLmKNviXoCkvSIXPMAtgP
	31ZIYEjjEBHY+r7AXarBy+vjH7ZhpkFscjF6a12C/TQhFQDDmakspo9RhH79Ab9K2sDfOcoYakT
	WGR1w9QF+WRIejDQcevZxFeB6/xwnAEvMuyqNnn2xYNu47tGLqZHn5RL61RE9HVdEUWiRK+CnFk
	zkraGgUuCVmLPCuCFDLOSxvWOXfPEFNU6kYbFdsil3i5zykaoolWFk6bhQh4OOBBLNDCUR0yBNm
	djxSt/k/YZFsPTnpYG0+ZVjMpejYTj4I7miyU5LJqRSkRZo19alGEZU/ALxy0swm3ixRcL6BQIh
	UrXeAfYmAINBfNktxAR+WQcaC6I6Y/SZi5YOQuINjErdOirm41H7xnJ+VkKFb5mS/ba8G5tOObU
	nw2zKbUf6LuhxFLLG592assPrH8RVgaLqMxG+XbbKTLBib0yK3zKK4IdvwM7GwvUNjn+z0dwtNQ
	uz9H46gSaV0tsSh9GmJP2kJMlEnc00tsrBrnIafAdemiQ30+5W49u3O0W+HKZ/HgCP0ilf9s2Ej
	OziQC8nDV12mWGWmnhuYePMjnRX8UkLtpgImOf8t6Rzf1tKD0jsA7+yShclrLA==
X-Received: by 2002:a17:90b:4ac2:b0:3b0:91ce:672e with SMTP id 98e67ed59e1d1-3b97012f2dfmr1722338a91.17.1797516289248;
        Thu, 17 Dec 2026 06:04:49 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef72f71456sm8435291b3a.0.2026.12.17.06.04.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:04:48 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Greg KH <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	stable@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: Re: [PATCH] usb: misc: cytherm: check the length of replies before using them
Date: Thu, 17 Dec 2026 14:04:23 +0000
Message-ID: <20261217140423.171408-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2026121437-giddy-blinked-79c9@gregkh>
References: <20261213105451.241517-1-vineet789thakran@gmail.com> <2026121437-giddy-blinked-79c9@gregkh>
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

On Mon, Dec 14, 2026 at 03:08:39PM +0100, Greg KH wrote:
> This can be made a lot simpler if you let vendor_comand() call
> usb_control_msg_recv(), right?

It would be simpler, but I'm worried that it could break real devices.
usb_control_msg_recv() fails unless all 8 bytes arrive, while the driver
only uses the second one. I don't have the hardware, so I don't know how
many bytes it really sends.

This patch accepts any reply that contains the byte the driver uses.
cypress_cy7c63 does the same check.

I tested both in QEMU with an emulated device, reading temp, button,
port0 and port1:

  reply     unpatched      this patch    usb_control_msg_recv()
  0 bytes   heap garbage   -EIO          -EREMOTEIO
  2 bytes   works          works         -EREMOTEIO
  8 bytes   works          works         works

Is it OK to keep the patch as it is, or do you still prefer
usb_control_msg_recv()?

Thanks,
Vineet
