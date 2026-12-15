Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797306944;
	b=aJA009ZNvhuR9udGEV8tFVV3mvH/pseI1dll/jgdb5UvQIv53ou9Ivb7uzjoEYOpANLq
	 atDXbaPfuMpvblyCCspYfHD0XmBjwlv4ESs23XdeDozCdiTYqtf8TjUnlD93xZazZOwqE
	 28Vi3jkpZSONX2cDRaSy8MBYOcxJ50PyPDb5vzOsp0rUd+CfLhmh+HyXIlvQmBTJfRP6v
	 nReCOdaXuVWQueVSYB3BL1Aia1Enqkj0OP4N/F0JRwygN+ftMbtauITUdjoK6fRgKHBOV
	 k3igDYjLL+KiYPRMxRyiN2lC1et0pQtf4irGcP+ssbLrN8Ljj9qpm6CVGfRUeinwv+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797306944;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=Auc+oreqtTFKqlPeefy4owNZBRc6GeXARayZmBpnfHQ=;
	b=pxOSvi/ynVZfR1+Uvsq68qjGh53Jodn3hoE8CEiB34u+o4N/PL+qfivG7tH+hyZrEL15
	 L01FrzQg5etJ4RGBan7jmyxLp2iHVxdEfYPe7gXCQiuS/hWp11G2zQJ6EmkcbkbUvs02N
	 OrYkRsT2jZbQRcVrB9Ys5gFjW9t1UANsWfI9bPdtMlEcbty0pIEaMJwT33wnPsI6hgGOf
	 rwceDgDx4Uetk7JvBITxL+eE9Ey6CRXdx952UZeQ63oo0iti1rEznPqZjMK2YaIQMgBDC
	 3PIE75fl5Hyh+LzCbFxIuY3d+6/YkjixTxnMzdjLdkpOWhqcMGY5SDmo6o+BJYct8sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b="qH6Ctn/s";
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B1C9606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 03:55:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B1C9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=qH6Ctn/s
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-5365f9a04c5so2634301cf.1
        for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 19:55:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1797306943; x=1797911743; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Auc+oreqtTFKqlPeefy4owNZBRc6GeXARayZmBpnfHQ=;
        b=qH6Ctn/s9HkTN/ILNdV913JLSm3fkPYfMtu8HA2GznhJVqlyJN6tYvkoRAP6vquMWb
         ppxOkCLLU4+JFK/spizlTlSOuvvnrRll59Hn+eoW0RP882mTU8PYTQWLbH2jp23hbSmE
         yzsv9BgVWJ0S5/AtHE2zV8WmenYfKeLj2PoRwvSESmp45EynXB5lePT5jih+4BMp783c
         EnuvgMp/B4tvohDgg1fWem8VULS4ZALZMq1i57/DC6qd0O8lgK/KtyPpMFh/UDg6vT+c
         BMgGwYi8BzitIJseI9J/mB9ekzx1vlHFf9i80IjdxtQn7Vz2uiGAn87y9LWyjlFvoEdl
         dHEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797306943; x=1797911743;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Auc+oreqtTFKqlPeefy4owNZBRc6GeXARayZmBpnfHQ=;
        b=b50E61fYOUh7GLajEYFoo1CNvJueE9FDg9sUsMZq8Jr8L793YWBoLyC337R4HBBnZk
         R3dLK6OGMj7jX/lTjR97GUkDz/8gYrg3B4LrmJ7T1Ru8p+JkZHF/V+cfhGjZYVtYA87v
         9TRoxpQyXmJ+C5x+4EDwcN8pIlYAHRJFl8/hGHI/K7ffgNGbLtYVUSRRdU29Zrz0guoV
         4Uici8jN6/SrxZxDiUfnFavfVZhuJNGkmc8FTXPUgTu6SyUmLhoFQXrGCF2SyZKEEC/2
         QShHiDqu3clm2dr+OM65GJyHD9PJ8jHjB5AhQIFLfYcDrJ3q+2y1ZucDJ0aUxwaiCHXK
         xI6w==
X-Forwarded-Encrypted: i=1; AL+hErEE9VM9ldTn7LRdAuaxzJRM9zEIg25NmoyI+LBKNh7aRk9aqcnaMDPlp3eMOQgZk26f60YOSej96Bw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9OCv3b/5AcKC2+JL+8ar6fB+40d4j099XJ8us7DBaCyGR5yTxf
	LV3BKd7WL7tS9dUHWLDZDYESxhrxTMMEpWfH/+KT2ggrGumTc9CfGkub6uGBzwELAQ==
X-Gm-Gg: AZFdTZfyi43x/SGwRc11q5V8FKbwlMiBUrQYOljADmowgLj87xhpjxRA2BmTyB1KRh7
	J6yuDLZwVNyiTyaH9K7exgKbnkWFsXWFtObgYZXrB/yAPXoFoARqtTd0KJTUwbK6JGyh0nUyhMa
	6MrqiT2PWhqv0N+pmnYdUq+X4TE19O3eGWv/Rbr0Tpi5RaC+h4wH3eK6iLo8tGczMuv+ao+BrzR
	/Fv853hftRP+7QpUFI5JdXWOUx3Bec9SrEd3c+1sl1fDnOL/UozSAkJ136lvu3PfdWGRxzEb7Xf
	tAMetRFnbGxfG4aJqTW8r/W7V8UDhoETNzjufveeKkTRyS+XlZ3OEWW09ZiHIDN5MWfVpFsFO07
	W6/rt1ft586TXZXXGuUWHTEkxnxzvS81ACFKP8TRdbLhtvU+w1HO2aR8PZBfZ+gSNPFCsS+/d5Y
	T76biuystpvAtcfJlMyclH//3Xlb7DA7WY6t+91TOd4XuazBJe6fA0NO8A+0I0lxLM7JljXu6WK
	S4mlnyjn7Piujedp8oax8HHspzHBaDXy5Fnsdb3vtBuVvKEtSfWDqPSqpEY/AUSCQiGTzaQXdP6
	0dY3JuF7IjsF3C84dQK+kRUof0G0uPnIcL28/wMiBWoUsx9WpUOO
X-Received: by 2002:a05:622a:488:b0:55f:4e17:1c63 with SMTP id d75a77b69052e-55f4e171e96mr127282021cf.6.1797306943207;
        Mon, 14 Dec 2026 19:55:43 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::9a34])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603305e7e0sm2410901cf.1.2026.12.14.19.55.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 19:55:42 -0800 (PST)
Date: Mon, 14 Dec 2026 22:55:40 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: =?utf-8?B?VG9tw6HFoSBQcm9jaMOhemth?= <tomas.prochazka1884@seznam.cz>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Michal Pecio <michal.pecio@gmail.com>,
	Nikhil Solanke <nikhilsolanke5@gmail.com>,
	Ishaan Dandekar <ishaan.dandekar@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-usb@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH 1/2] USB: core: add USB_QUIRK_STRINGS_BEFORE_CONFIG
Message-ID: <10be1bf6-46a1-4d78-8d2f-21cc3086b5e0@rowland.harvard.edu>
References: <f9c4c1a5-a43e-43e5-a03d-fe6d73ed9c85@rowland.harvard.edu>
 <20261214232253.2490066-1-tomas.prochazka1884@seznam.cz>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261214232253.2490066-1-tomas.prochazka1884@seznam.cz>

On Tue, Dec 15, 2026 at 12:22:50AM +0100, Tomáš Procházka wrote:
> On Sun, Dec 13, 2026 at 09:12 PM -0500, Alan Stern wrote:
> > Instead of adding a new quirk flag, would it be better simply to read
> > the strings first always, for all devices?  Would this have a bad effect
> > on any devices?
> 
> That's something I considered, but I ultimately went for the quirk,
> which seemed like the safer option. I don't know of any concrete reason
> why reading the strings first for all devices would break anything, but
> I'm not a USB expert. I'm happy to send a v2 without the quirk if
> requested.

Perhaps you could merge this into the newly added 
USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE flag.  After all, in both cases the 
effect is to make the host act more like Windows during enumeration.

If you do handle it this way, it would be a good idea to rename the 
flag.  Something like USB_QUIRK_ENUMERATE_LIKE_WINDOWS maybe?

Alan Stern
