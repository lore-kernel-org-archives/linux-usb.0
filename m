Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797881684;
	b=eGfdyPppH6sZPfTNuek49erzS4I3mo4TYouT05ZmHkTYA1MdN7zj5VQfyVgG4LkRf4Fq
	 3+nJPz8uem7QrvGo+E3maOBX4PuGjaYAd8hIh9bUXniVp+gwrAmiUA7J3DQnc5iNGZnr1
	 Y7QuYjdA7Xeq6qsKvaop9uTu+M7nRtJ69XcJ+0v1nSz/6IhbV+HKHGt8QYXH0/VAW8tMh
	 blK+gUcj1j6gxt2Sum4XyuYHlkUQ/CCBeHL31wi8PeIqk8p2ynYNG+nX6kJ58w4k6CdoI
	 eTzu7fGT+n5lSQbPMKzkn4y2GHgq8hk6D3mdyJKcyhKCkuyu2Ez8TG4+odXQlfGEz3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797881684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=9QkVqlALJvdXa07cY7w7k6faShc1uXbI53lNDD2VpEI=;
	b=l030fYI9SVAVK6OKVpdxFVki0HsiQ2jkQeVxa2fmLMjz4DjdAywmTDK2EJs+mEb8KwXP
	 mA4bKyl1O6qZU+9uVj2yByTM2kEk1G1oduPaEJb92bCvBOM6j8glLhQKT+zUkrQCHAEWO
	 KsI4Bn6+EAqnJjYSxb5oybf7Utd/qIs0wzVDYRrdBEL3ler3fow9lP9QgHHKDRpw6Y1jN
	 IhZE86ew3WXRzDAy4YRvq6ZTGSlg7EK5tncIiwCGM0EeirRmv5N19IilhwD7xznPnnKW6
	 poWvu2vUG7PO8Hvi/Cc4Fs0wyMB0+AYT79HrQvc/cB4BjCs4yYtQ09pXf7i33RUAFag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=FMXCuClv;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FF50606A330
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 19:34:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FF50606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=FMXCuClv
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-7255d0d41ccso86041eaf.0
        for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 11:34:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797881682; x=1798486482; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9QkVqlALJvdXa07cY7w7k6faShc1uXbI53lNDD2VpEI=;
        b=FMXCuClvGLOpud/r6zGGa0Je0x3CnXmOgmql1GswH3wlscvO3w4KseTL8JwmBspVIy
         KE5xuhxhD4lFgWgCd4wCtMPDPudFPidp4znP88+13cfCsZenM8OseTtEurYJq0ETruuc
         cDcxfwfA6XaU3QGN+9e1xURNPrcOeTEWjvjCQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797881682; x=1798486482;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9QkVqlALJvdXa07cY7w7k6faShc1uXbI53lNDD2VpEI=;
        b=OXHGh4Wq63AqdxUFsAplpxqsfJF8JLFE/CdufRaBW6Cqp2gFM+n+tEcfg5A0gmScyC
         FuwtlpYy24ccUu3P3Jv383I2Dtin6IdGlKXcSvyU1rdB59afzVhyIwRSChY7zENqloA6
         q4ESOjaVMj3SGv4mE4HL4YecCHj/Z4htPxYuBsYWIh6yU6CWhW2Ea87oK4zWHf5ThxuQ
         6gZ8W8eAhfvyzfIjYbmhEkMJ/VCLc2vWaz4fOcj39Od0sci99F+yqWmd93gysWnAP+vU
         KHFXUveAaXVPH+w8iqzlP7f/GJz+vJR/BnuCQn5/55DsNWQ18Ea6sF902h7xMdCcfazE
         ioeQ==
X-Forwarded-Encrypted: i=1; AL+hErHrQsgxP67af5DAOO08654+5WTVpJYUZitali+YInJl7PUp6+zTem4kKNEbo7sB8KrvpaeZf10MNAo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEBPzyaepqYAqdmXXhwiviYVqfFnpAZ64v4OL4MNqgABf7tD2G
	aCnYt/C7S43bJZOvxeloaLM0WblGHJvUJ4onp2FahS8WFkC77O+JZ8jXFg92t4aQkRv+G/VcpQc
	XaJksI/4=
X-Gm-Gg: AZFdTZe19igxWRtBsI3SbaC1JQf7tg0WYC0ZojmOnqSMFZb7HsVqwbB+er9hxqdod9M
	vbat+atGiyJiHNqm6AZx9HRM/kcL9VZ3VpsHWmt72vpXyu+STYZxhINzlWqFFGR/baKN8hoxn2/
	Czz1/9TYzTJqG5GXz+raWwFU1KewAzxI+VidYWajAXSubn/Qb5LHCcNxElSTpT0WOTWXwGGFfMo
	lAj9g1K8nfy1jIWC+0RuaUmSUQYrKQZa2Wt+p2f3r97xkZy4TN5ymSWM20ACVqD13H15NHM8ap8
	zZ3126ZnaAtIRAvyUJU5/Z/bbAWNzMSyHgwzcUb61JxFXvLGTjjZTi86QPzz3/CAp069sqgimW9
	tzetItw7lFQRpJDdTgUYUqlHuviLpi7C4ZBHJbAllLxzIRC6eC8qjFNfu8jLptDyvMtWcDYsLs6
	xrulO6iZ9fufO4vQTHw5uC8KCy+Db4DEUj+9o6kGCvAwFCMeK2GJFzgWcUUO1Q441cVN5QNaVKe
	QmxGkdbHTSLQ0WDtXMjAnxskT7AcQnGAXFQHEj+UjFG7w/+lRIs1iDMmUV6mlgkugGBG1mt3BS5
	iyPg53OgsqzBLdd904ePQ3nNJMcVvui/yNqWUKbOKc1ndBw87m/7QWQeefsSuZJhJVlACvM58Bf
	KrwwL
X-Received: by 2002:a05:6820:6ad0:b0:71a:fdba:b5c with SMTP id 006d021491bc7-72ec8953c97mr5536631eaf.53.1797881682495;
        Mon, 21 Dec 2026 11:34:42 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm6340743eaf.3.2026.12.21.11.34.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 11:34:42 -0800 (PST)
Message-ID: <f2e1148d-3ed1-4a5e-aacc-57b59bd8fedd@linuxfoundation.org>
Date: Mon, 21 Dec 2026 12:34:39 -0700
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
Subject: Re: [PATCH] usbip: tools: Match the vhci_hcd platform driver exactly
To: Alexey Rybenko <rawpublic@ya.ru>,
 "valentina.manea.m@gmail.com" <valentina.manea.m@gmail.com>,
 "shuah@kernel.org" <shuah@kernel.org>
Cc: "i@zenithal.me" <i@zenithal.me>,
 "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
 Shuah Khan <skhan@linuxfoundation.org>
References: <254331797875049@mail.yandex.ru>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <254331797875049@mail.yandex.ru>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMTIvMjEvMjYgMTE6MjEsIEFsZXhleSBSeWJlbmtvIHdyb3RlOg0KPiANCj4gRnJvbTog
QWxleGV5IFJ5YmVua28gPHJhd3B1YmxpY0B5YS5ydT4gQm90aCAidXNiaXAgbGlzdCAtbCIg
YW5kICJ1c2JpcCBiaW5kIiBsb29rIGZvciAidmhjaV9oY2QiIGFueXdoZXJlIGluIHRoZSBk
ZXZpY2UgcGF0aCB0byBhdm9pZCBleHBvcnRpbmcgZGV2aWNlcyBpbXBvcnRlZCBvdmVyIFVT
Qi9JUC4gVGhpcyBhbHNvIG1hdGNoZXMgYSBsb2NhbCBVU0IgZGV2aWNlIG9uIGEgZGlmZmVy
ZW50IGNvbnRyb2xsZXIsIGUuZy4gL2RldmljZXMvcGxhdGZvcm0vdXNiX3ZoY2lfaGNkLjEv
dXNiMTAvMTAtMSBBcyBhIHJlc3VsdCwgbGlzdCBoaWRlcyB0aGUgZGV2aWNlIGFuZCBiaW5k
IHJlcG9ydHMgYSBiaW5kIGxvb3AgZXZlbiB0aG91Z2ggdGhlIGRldmljZSBoYXMgbmV2ZXIg
YmVlbiBpbXBvcnRlZC4gTG9vayB1cCB0aGUgcGxhdGZvcm0gcGFyZW50IHdpdGggbGlidWRl
diBhbmQgY29tcGFyZSBpdHMgZHJpdmVyIG5hbWUgd2l0aCBVU0JJUF9WSENJX0RSVl9OQU1F
LiBVc2UgdGhlIHNhbWUgY2hlY2sgaW4gYm90aCBjb21tYW5kcyBhbmQgcmVsZWFzZSB0aGUg
ZGV2aWNlIHJlZmVyZW5jZSBhZnRlciBjaGVja2luZyBpdHMgYm9ycm93ZWQgcGFyZW50LiBU
ZXN0ZWQgYm90aCBjb21tYW5kcyB3aXRoIHR3byBtb2NrIFVTQiBkZXZpY2VzIHVuZGVyIHVz
Yl92aGNpX2hjZCBhbmQgdmhjaV9oY2QuIE9ubHkgdGhlIGZvcm1lciBhcHBlYXJzIGluIHRo
ZSBsaXN0IGFuZCByZWFjaGVzIHRoZSBtb2NrIHVzYmlwLWhvc3QgYmluZCBhdHRyaWJ1dGUu
IFRoZSBsYXR0ZXIgc3RpbGwgdHJpZ2dlcnMgdGhlIGxvb3AgZGlhZ25vc3RpYy4gQW4gQUkg
Y29kaW5nIGFzc2lzdGFudCBoZWxwZWQgaWRlbnRpZnkgdGhlIHN1YnN0cmluZyBtYXRjaCwg
d3JpdGUgdGhlIGZpeCBhbmQgdGhpcyBkZXNjcmlwdGlvbiwgYW5kIGJ1aWxkIGFuZCB0ZXN0
IGJvdGggdmVyc2lvbnMuIEZpeGVzOiBlZjU0Y2YwYzYwMGYgKCJ1c2JpcDogcHJldmVudCBi
aW5kIGxvb3BzIG9uIA0KDQoNCldoYXQgaXMgdGhpcyBnYXJibGVkIHRleHQ/DQoNCi0tIFNo
dWFoDQo=
