Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797881860;
	b=qflfoPMwV9ilFz1xorEOQgET8qJkzqprRZuMMe2jPflfNTQGAKrlOdkZsJzNCIBR7yvQ
	 OglWXKLJysmQDTcfh7b7HqJJhoRyxTEeZzoSzvD6aXvXWAkAf7DEn7aDaa5goJllKGnlw
	 lOTYyEsJhS3layyXXoQmFKCDP1AnKtzoAGaI63dcUuuvJJXZ3gRyvLKn2dmyX2U7bjxlw
	 rX5yVEisWeyPWiMkqUoavQkLFEUAYLSDieEcxuzdrkeHYLDdi87r6ILrTzQLTf6bzWkmt
	 XbRvwsdZmWVDQVpXlCVoAeN6Pz9EolJ5uJCW5vrPGu7iJSkTGb/aaU7v6bw5PmSRg6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797881860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=B+88aQchgCVa6+hnfFVBcLtHFYfK5/9G8bTAQcrZS6A=;
	b=4VqI2+pNob4YvwJfDP589Bbc7ubHeNyVSsHTPawekilh+7C3vY+oHxKjS6sk0d5WMSQo
	 rybPZy6tsKG75gyZ1kwkFFoygN2ogMd/+D0AX09VYatcEftoJoI46MwHVjgo2TPcMdzlA
	 AEbEYhRVor13jXSZCAxw3WZE5cTLnNG73v3qgoCAX2RABnLpXR4DcozROPgDLXMs/Jm24
	 lW1liv6C1OrL8/6ifQiJSPcYkg5AFgbgR0u/+Owj+ZRzvx5d9nmqL+MELoTpUe7quqz3q
	 Z8Y5DmzkqESQLU5yvWO/5eD8fo65AkrTem5eq+8Foh0wrvMuakhN6wd4ygOaGE5qrsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b="iSjq/C5G";
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 234F8606A31A
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 19:37:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 234F8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=iSjq/C5G
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-7309ee564feso99467eaf.0
        for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 11:37:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797881858; x=1798486658; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B+88aQchgCVa6+hnfFVBcLtHFYfK5/9G8bTAQcrZS6A=;
        b=iSjq/C5GWE3G4Mg4/iMSouMs0PeqRmJzhXS4qZlQlp/vxLlI/RTB6CAeUuHTXNgtzJ
         vvPu7J3j462JyOzo6rFyVrtYAxdEsbCRn3z7ZAUIOSeFNZe5BOydVsEf1rBjiBSiDJCs
         9nwsZucsLR3M8zdXSCwgongxcw8gIzvNEnEUU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797881858; x=1798486658;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B+88aQchgCVa6+hnfFVBcLtHFYfK5/9G8bTAQcrZS6A=;
        b=XtU0+yyDSO6qA3uRKc0/t7MAt6Th6JauHm/Xqu91MNRBlD4CL3OIWAvexfWTIz8dQU
         ENQGMoDgYdw8n/7DzOFJHbtfqEyuMlrERN7keWX5rMmpVxPE8Fovb+3963bfaXgxbQC4
         MOryuTMDRd39+ws2rec5wibPFVndGz6ZtC/sf3h38EjXStci5vzHYcRbPt2SpO8/AaAa
         rwXzOjAXrWtsRBDffHqlBReCNlBywBUYqJxQFgus/1oK10qL6gjP7gUIs6zcW7R9g1Xz
         q8jXDbrM6nORnm4xWl3pZK/O1JSKdQrujDfZaDRq8HODXf5ABFCppHDzQiO2fUDvIyF5
         Nnqw==
X-Forwarded-Encrypted: i=1; AL+hErF4mXdSnGcsOcR6d7U7ZYyoZUNa8pOqxTeLgCXMc0aijvAUJJ8MwjEjNCZyBOMfuAX69jjCWiiqEr4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPHnSkkDeCjbALpX3JuKyYcoxne7mPlXlkrt76TMqL30sSLAHI
	H+16CVZKvLNwHmIDDFIElk9fufydCNxbgq4AbYqoZYnvVCrSbMg7NqQ+1sV4acyFlSA3CRu36ze
	Guc919jk=
X-Gm-Gg: AZFdTZcuNjvPIJ3uv4CjooqqyVfmGvgpHt7ZzyoMR/s3JvcYLMEOpeWgKt4/0Bm8xmh
	dT1Bebt6L7BXkcdD7y75n5LggzUbH6NzoJwQv51vAOopdH3+/0ItaG8WhLPLgTHNBhbKml+4WeJ
	gyUKfWV+qNn0vrSBSSrJIk20me+N3Osyntq9rPhyrkSTkJj15EExScbqRp7FtKgK/ICqiioRg77
	OAAx5ai852shnGWRcMLqlJl5DjBiFSSvI98i3LyF3QDXVjTqsleIqHCLIdwyFY8Xbuw5JTxmKZI
	x2UoB8Ozndw0KB4sj+W8qv58/zQJxODQEAgzAVzneRHJUtTKGjk5ULqOamRVExIGU/NkAfLvXIg
	E3+OLKeGSPJ4EdAhZ+0V/MXCusgHTrmocl9KiGiHFm8/q9qZWxaVdvISGpB3FXcdGmY1/TvGwb5
	TsEXV2iQtJUVU10hqdBDSuwndgR4fLsoovG9nEks03aybWKeYQCURNVA07RTC464v6/g3TpAEn6
	ZJGYoEaDTnmeY2VJhgQ6FfVpgrEMETbVQzbaHMVoq8VKuV2GkXZhnmZY4wyMn8X0Okr83Q63Hge
	Y/dDvYqMVye1ghhHkDEm1qZDqH8MicyuCQinVbHX/rVMWMFD94+Oq10BY1ObCOzJd9cvn2kuzwI
	lPQAD1A==
X-Received: by 2002:a05:6820:220e:b0:71d:fddd:74d6 with SMTP id 006d021491bc7-7396e677bc0mr664032eaf.58.1797881857986;
        Mon, 21 Dec 2026 11:37:37 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-51204326681sm7420602fac.1.2026.12.21.11.37.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 11:37:37 -0800 (PST)
Message-ID: <7c1b74ed-7ac1-4855-ab85-4a6aec8227d6@linuxfoundation.org>
Date: Mon, 21 Dec 2026 12:37:35 -0700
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
Subject: Re: [PATCH RESEND] usbip: tools: Match the vhci_hcd platform driver
 exactly
To: Alexey Rybenko <rawpublic@ya.ru>, valentina.manea.m@gmail.com,
 shuah@kernel.org
Cc: i@zenithal.me, linux-usb@vger.kernel.org,
 Shuah Khan <skhan@linuxfoundation.org>
References: <88251797877705@6d76219b-f457-4b7a-9453-c83b90f0bbb1>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <88251797877705@6d76219b-f457-4b7a-9453-c83b90f0bbb1>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/26 11:28, Alexey Rybenko wrote:
> From: Alexey Rybenko <rawpublic@ya.ru>
> 
> Both "usbip list -l" and "usbip bind" look for "vhci_hcd" anywhere
> in the device path to avoid exporting devices imported over USB/IP.
> This also matches a local USB device on a different controller, e.g.
> 
> /devices/platform/usb_vhci_hcd.1/usb10/10-1
> 
> As a result, list hides the device and bind reports a bind loop even
> though the device has never been imported.

How do you reproduce this problem? Please provide one.

thanks,
-- Shuah
