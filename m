Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796155141;
	b=IGFp77Tri6265OvWVIMyU5JH7EXclBTh1ItiSCYZM984t+MSFLN/dzPxwqgpO7NBAFze
	 WkGvJ4Yu/E3UKAN4mHnYpVh9a3Puc38TIkztG+EwYpO3XIH1Zr3fLolVz3NQH/SbC4fXY
	 XqEIP+NIEOx2615mA96MkDLnk3kkYVAwqjKROzigkhrzLHw9YMxjAoCqbjmkS4XJMJAT8
	 gpO81QUokd/yLYiCPFPNvbI1z4a4ij0KK44VCm1u1EQzKZomY1FfmG1tX4YnMo6Pv0Unz
	 j8G3N/5IYGAw0tVAaGAnrSL6isHnYYB2QclMVWrzkYLfw1j8FFAzGD5mvj9Q85iT3VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155141;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=JkEELkZVRu0OFganUYrSUU+dgC3a+N7TVXfTblrUXOo=;
	b=vSc8s1dxG7lHmGdGBIyFvphd+PH9bfoGGKbrK/hnWkm3oUeJouOU5LzL1zoGF+yop6Nn
	 DUNvF6hLuc5U4Ujm4aAgaRaHBFsMfhc7xWDsGds2lsRIjW0GuCIAA1GRYSu0kiMnAGAym
	 UKzlfZAHljhIMlDEflCjUuJ56Xjw4jmvN3wkzIHO5LSwKbaB9D3QL+6+ybhAVsC6/KWS6
	 UYMH0+sT66FLQ7CjBSCTn/MascmU5YXvRVt4HRrIXV+ymIcdloqMpF1EUOA19vM0IVhQ0
	 p6v5BqJGPlocjITLvuKjATmp8FROI+qBTWt4vyRwQ34gR2eoJNnN76f1Y8+9Os1nnTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=SnGfrDxl;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A522D606A320
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 19:59:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A522D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=SnGfrDxl
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-93f20c3aaa5so996286385a.2
        for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 11:59:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1796155140; x=1796759940; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JkEELkZVRu0OFganUYrSUU+dgC3a+N7TVXfTblrUXOo=;
        b=SnGfrDxlvsiTbNBD7rVwYBn74uQnDb0/FhOAazjY8KwC8cQAr+LbZd9FIJoJpa6UVD
         KrWQSjLDwdbwDwaWs69YIz7gZ268GZ9HZfuvgZo/oAh29JM13s3yrvlHdH/mI0rkZM8J
         O0zGNMEkppFrmTIY4pnS3enW0Wb5ewd/sWMcNZavPKzc9Bvf5eeK+d1MNtqEn8vpOTqc
         IH2VFsSwAVjSIp9dxpDYrBmsGfpFHbhxSzTchNAZ32eTaAM2FUxUo1cO67ViKZ/yO/KK
         576VwBUbC2FLpm+d7+lloW2Hi2M3P2w0KTGre9Y9P+51vkvMXbDNd+d/Ax7i7Dhgv7yu
         w4Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155140; x=1796759940;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JkEELkZVRu0OFganUYrSUU+dgC3a+N7TVXfTblrUXOo=;
        b=tYB+6MO/3LBJ+7a+9aQgukYqOUCCJp5eG3rqH8JLOWcJm1fd7IhShlTlqXGPF4yJPg
         lUzxVLrGkUixOpltuNn6ASLLGANp6dH5oAu3vfLuUqvkPZ8IpL9B7vNqKxx/Q8wuMQV+
         +ROsJLv5Uxt8xc/9c12STWgtjt3Skx1pNG2+/2pznpNmkycA6cQGNf710Kk+MlsNQ9HY
         mC5GKrm5vQmxvfVLT4T2C3IhopbcWPYp2BXumqSwUkm+Xg+0OiQ9ZR5kKEW7zOg1Xh3l
         TBvdnsVQX1IxTEbhm/u6mJk0HChx0rsagbEJ577AUDo+F3cRg+wosUMs1Yn/Grfl03hf
         eGsA==
X-Gm-Message-State: APuU4Z/cK7NEAw7PUeuDygdhzOlnVwYZJUvP1Hy0zApi4rIYXchVZIeT
	4Zll7ECt6sGmrm2dwlaEtKq7XWsBH+ECrJP84acIrRCOwOVC89ADZRppQNlrRuvE+w==
X-Gm-Gg: AZFdTZeSsXsrkkWO896YjLcmjWuzRiDbt3wgLEOy2G4ChB9VepWG4LERGcWAG5Hfn/h
	5lMCcdl+5g0mG7ZR36Pammo4csFuIBLxeYPZw3/ETZIY5KFRDABZuKfZ/wQSwA6MsCdA7U2y+rr
	L59dFH3yeywBh1nBcbZU/pxMDbJsyKplpFUBG9E6qlMaiy9Rorf3FUw3kFGrO4B3Kb4Li3X5QSE
	Vl+anU0K4Y7CRBRBt7JfkjgvQwPQzj75isOIqS0vl8bFFND69/c7cs0Tk/2ef93XtIddEf6qiVM
	jI/Nu23xkvyW69qxQtT8OMXupY2qLVo2G1vd+KBa34FZB+zbRguxkeTTiJbW7bRWwZQYMpkPtCv
	cDm7Bni3mzaR9y0NAiomd6zZOyM2sFte7N/R9vUK1qBzkvy+keMSwjrgOID+GRVMOGP2xSr1pDr
	ybfU4VvbN1mMZexHkcBUEiJxep/3djzPaNT2kmGa/AUrd5cRMvF1N1xMVKTJxrLxx2TQnwEgG/G
	2Zf3do0d3hpSTRW6fU0U6T9nXWmWNYFx4L3w2ftN7zTrBPmedG0MDXlvBo4boCVd3QN6f4W9F0d
	uNdNTGGRJcUwD7o1KHRKm6jp+KN1
X-Received: by 2002:a05:620a:2a0a:b0:93f:43a4:a47e with SMTP id af79cd13be357-949bab1dadamr7432947185a.43.1796155139594;
        Tue, 01 Dec 2026 11:58:59 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::9a34])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb3f5c31sm2915271885a.30.2026.12.01.11.58.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:58:59 -0800 (PST)
Date: Tue, 1 Dec 2026 14:58:56 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Yunus =?iso-8859-1?Q?Temu=E7in?= <ytemucin16@gmail.com>
Cc: linux-usb@vger.kernel.org
Subject: Re: [BUG] USB: CP2102 bulk-IN repeatedly delivers identical payload
Message-ID: <94a5fd4b-a951-412f-b988-99bbfd7244c4@rowland.harvard.edu>
References: <CAHMHJS4jsDFmLjkbaQPgus0YbxX8vSFX=SuJoLZNxn=jQ7A6XA@mail.gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAHMHJS4jsDFmLjkbaQPgus0YbxX8vSFX=SuJoLZNxn=jQ7A6XA@mail.gmail.com>

On Tue, Dec 01, 2026 at 05:40:42PM +0000, Yunus Temuçin wrote:
...
> Has this pattern of successful Bulk IN completions carrying identical
> data been observed before? What host-side evidence would help
> distinguish device-side retransmission or stale buffering from host
> controller completion behavior? The captures are from usbmon, so
> physical DATA0/DATA1 and ACK are unavailable.

If there are no errors reported by the host (you didn't post the kernel 
log so we can't tell if any error messages appeared there, but the 
usbmon trace doesn't show any transmission errors), then the 
retransmissions are almost certainly caused by something on the device, 
not on the host.

Alan Stern
