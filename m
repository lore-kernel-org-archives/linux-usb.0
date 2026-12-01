Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147366;
	b=LKocwSPc/IELwN4qGzsS1xQGhudFelI2FNYaQx6jAw7tj9YA9om3ue8jArPz9M+x6hwY
	 fynLCBxVDwtFDd8K3xVtD31vsmR+ieskAv5HNrT97uWwod3mDPeqcXuFvg6TOVkMR7eui
	 6YVV/CyKH47lYOv5mLWYY1769RNna6dZrlNcsNCYX7yOTep4zivvKv6K/o5IYy9ZUFNYM
	 xojaqhgD1TvoOorWRTP4SUn6OExNsTn7tJxtdZwS1HPWIhcG0Tc7nx6+s9OzvUyKaaFL8
	 FlpqPPgn/zL1SeUN+rlARyZ98zLSjEMcEJmShg1A4a2xm7ey3hTF0vRIIDdZoTv7tOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147366;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=E/z26ZeobpVpeL+mIkSw0wZjSKkHHZhwoTcLPmgqqbk=;
	b=i0NSCb94HxgWx1ZAlmxSc6xvnGU0EnrzDQk8e5RdUbYSuhsDk4PsK17c9T5budNfLrKq
	 TCtdGKLqLNUZ4B0f9Eyb9xoaZ5DjbDkmSaMbmKD6nVgbas0A4X9JyacCXENL0rQlzVQrr
	 PW0JVVk0lOWMKGW2rhiQUS5L4T11OUQblXPzccnlIZJ9stKyVgBJzgAPcHOXFctCGy94I
	 XDbg7ivL/He5uzhxtAIoVnKGFauHIXyeRkO4paw58PAD8tXPb5d2f7cTnesGk0oe3KKM8
	 GxV6Blhhdw+dqkcZGX58Oknt1CfJalIq9e0UY6D+k7kUuK8dmgubwgTS4Aoq9J3tdOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ITackWpg;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=H1+Liebo;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28E8C606A31A
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 17:49:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28E8C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ITackWpg;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=H1+Liebo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796147365;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=E/z26ZeobpVpeL+mIkSw0wZjSKkHHZhwoTcLPmgqqbk=;
	b=ITackWpgwoKahYlu5dgszh45XIucIoQBMHgyitGhGBqSHPaUHG96oJr3GtB6jgJ/EgS8Hg
	f614iMmtczlMUGPMsi/qiEgz55JB6ph5HkMv4YFxDgNHLfLxkQCHvUbJNtec70TWcEqsKl
	iig6FD/dyTS1Qwp+eVhmBoL8Fd+AAKI=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-678-NDbywoapNNmzcLQG3anWUg-1; Tue, 1 Dec 2026 17:49:22 +0000
X-MC-Unique: NDbywoapNNmzcLQG3anWUg-1
X-Mimecast-MFC-AGG-ID: NDbywoapNNmzcLQG3anWUg_1796147362
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-48e0461e040so10261467f8f.0
        for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 09:49:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796147362; x=1796752162; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E/z26ZeobpVpeL+mIkSw0wZjSKkHHZhwoTcLPmgqqbk=;
        b=H1+LiebosCPjKEY1H+BjlTqXRIFz8gZTTZQBgtvrdT9/tMxuVnivMO7roZMpxEBLD6
         +ZEcQQdzwnhdWjCu+fUpN+O/YYQ5IHNO2HpB5yaoB7ryqfqziGe5tpsZqj8aTV7Ix4p3
         Hl7L+/GDu7+bgm8LE+Zj4QQYetFvYfgR1/S79h2BorzR5wBlTl8xhhdTSX92ZdTb5sIx
         xwY50JBVMKLOdq95MNSVAovnVzqDRcv83M7oAPEsc8DXRMbFpFzVxJT4SyHNNAyVV3Ym
         YTqHPiabrtwoBiuYLi0l/3a5nfdx+G3lnZ79Kwgzud6iSnb84VB7jU/yWlWynAIHYGSh
         AttQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796147362; x=1796752162;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E/z26ZeobpVpeL+mIkSw0wZjSKkHHZhwoTcLPmgqqbk=;
        b=UWJCVgYFuGRSysslWvZzHaZ+w0XruZtnaFfITWIn1oWRDCbOBZYoOXUGa9Z6zElL1S
         XU2+hc/aURoCKw3Cppz0yJ6/EnXr0PzUcDtNHswlJU7G72XHa3AphvGmcfIWey5hV1+l
         LiNGH3rX7QLkBf490nQ7nq56hJ7FUwWkQFZUp/HnpSmd8kWOm5vOa3vIp4IBHpL1DwVP
         MfdvYcF8QDNvwkz1z6a7qc92RSFk5pIWi1bgt4Lhq/8tgn7cuWhnkkDvIc8jQrpb05qw
         p1LgbZuzysJMuboh8dQWy7S2InF2p84McMLMKuccCGTEkkKah/3Vbw/nTg4udOmhcKGs
         1cfQ==
X-Forwarded-Encrypted: i=1; AL+hErH89tdqptcLe5bO/FJdu7uQDAyq+fcNACY7LhXoDX64HMOmmL+NVaxYco+TT9TB1p05ahb8BfMfRiw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9mzr551QnTJcUDE4RMkK8rusdlNm4GvH7ABoYi58ju8mZw+fyG
	n2zty/idlw9HrhtOhnZPxzqFL0Y9gIiXjmkP/zVrPC4FvuN1DwTzTOGVhUJG7Ncz8ykSeUpNKIw
	0EQLgMRKUdVwV6uh7224Cf+COuVCMC2hRcGDihUFrmd3c6/u/oUTaO65Z3wYo7A==
X-Gm-Gg: AZFdTZflZXVsHPdo69ncWkSY0/hP8sXB9x+M+m4nEKT14+q3tasrT7Zb+BmMDff7G90
	vdmoQQufKO0sAy24uETKdUc0eDEaViot4bEkJY1cLLXyHVJOdkFM2Ti+uLrJMklHPlQDlkrdb5g
	H/BzaF8zHvncwgB/R0irpKi7IvSeFBX89skXo2ddL+AUf0oCWmxRMMtrvqpiYlgW1PyWGHRv1/k
	OdexO4q6g64oR43/JWBttKrLnpoJE4vW1a4qe6G23/eq61b05gbg/KpXAetr2A+AWlOTFIL/n20
	AYTy5giwS/GVjCA8hn8/13IuvLiH9TtHVU+Em2ptg5cmDUCkOIZjsr3He3ARnZQiS7TNquL6kjc
	PkhJG7jP/VqmA8Rqazj3ho8qWHQxD7yKwv64HWdJieQ==
X-Received: by 2002:a05:6000:990:b0:493:ec0:861c with SMTP id ffacd0b85a97d-4abb0c5d53fmr70805483f8f.16.1796147361533;
        Tue, 01 Dec 2026 09:49:21 -0800 (PST)
X-Received: by 2002:a05:6000:990:b0:493:ec0:861c with SMTP id ffacd0b85a97d-4abb0c5d53fmr70805433f8f.16.1796147360855;
        Tue, 01 Dec 2026 09:49:20 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1529:2e00:86ec:bef7:c309:ba1f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm69680773f8f.7.2026.12.01.09.49.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:49:20 -0800 (PST)
Date: Tue, 1 Dec 2026 12:49:17 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Igor Skalkin <igor.skalkin@oss.qualcomm.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	virtualization@lists.linux.dev, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org, Eugenio Perez <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Vasilii Ianikeev <vasilii.ianikeev@oss.qualcomm.com>,
	Aiswarya Cyriac <aiswarya.cyriac@oss.qualcomm.com>,
	Anton Yakovlev <anton.yakovlev@oss.qualcomm.com>,
	Trilok Soni <trilok.soni@oss.qualcomm.com>,
	Matias Ezequiel Vara Larsen <mvaralar@redhat.com>
Subject: Re: [RFC PATCH v2 0/7] virtio-usb: add dual-role virtio USB driver
Message-ID: <20261201124846-mutt-send-email-mst@kernel.org>
References: <20260924160907.145405-1-igor.skalkin@oss.qualcomm.com>
 <cover.1796144390.git.igor.skalkin@oss.qualcomm.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1796144390.git.igor.skalkin@oss.qualcomm.com>

On Tue, Dec 01, 2026 at 06:35:29PM +0100, Igor Skalkin wrote:
> This series adds a driver for the virtio USB device: a dual-role
> paravirtualized USB controller. Each port of the device is either a
> USB host controller port, backed by a per-port HS+SS usb_hcd pair, or
> a USB device controller (UDC). Dual-role ports can switch between the
> two roles at runtime, and the switch is exposed through the USB role
> switch class. This is a device-driven role switch, not USB OTG:
> there is no HNP/SRP, ID pin or OTG descriptor involved.

Thanks!
Process: pls start a new thread with each revision, not as reply
to old one.
