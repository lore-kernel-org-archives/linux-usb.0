Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798144576;
	b=RpecFHU5WR7rSzWGHYoCxvTmBFyUX6X4EXq5iHj+3Jf9+Ke0SFa2a3DJ7AmM4tj/7pfE
	 7VEPlK0cE7Kr1ieIGRhraE96/u2YqYg7cQ5R95QAzXlIuY14abcjjKZny3dYFTSa3tLNI
	 LTW9PIvHPgwbC2orDnF9I+CLv6wSSln4cShARsP746RgAK8mO9GRc52hmy37cZU08LOjU
	 EstOShxKk7RUEQZaJZP8cO2jsXLb0QzdLs3HqoBaECdaiyVNB4R3wp+lOca844tr3NwbN
	 Apo/ZzhnPfS7gUXbdIrfC3geUegQmjSIetsyeH0T6mN6MSx0XXohuctvEWta9Q3DeFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798144576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=gWxRVs0PJkR754AMgEdrHVAD/nizgm+lqFjI9mowPSY=;
	b=sTPB3QJ7TF22TnmH9au1YdD5pfoVx94a+SkJpJJHI152qWqqxbFyhKM79KRYcRlBH2ar
	 JB3hnclAGhwTRE4Cr+oFknSJqM2EkHF0PJZPCDrnY9zfOnc91TDMLkwV6kMJdxvQWMoZx
	 3Z0ISMwzOjACtwDiz57DAVTAlNVInaFYE1vqJkC5Dy8B2NBuMeWtQ/CHdWIns0v6hLfdL
	 SswccvzdTTPX6CJxo3cHeEnVaijZPJc3d3CRtqBmIQh3WQY/9YinKp//8Kxf9iuYH3wQi
	 HG2ZtVnln92tNGqxc5k0x9qIPwX/C1ePztxZiWFrc3ZUiBMYSVKwZNCRpZ3wadL6pyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b="qiG/UsLq";
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82A4A606A31A
	for <linux-usb@vger.kernel.org>; Thu, 24 Dec 2026 20:36:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82A4A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=qiG/UsLq
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-924848d319bso26956536d6.3
        for <linux-usb@vger.kernel.org>; Thu, 24 Dec 2026 12:36:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1798144575; x=1798749375; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gWxRVs0PJkR754AMgEdrHVAD/nizgm+lqFjI9mowPSY=;
        b=qiG/UsLqOEQsGFfwxCy5WeHMs20TX9z5hSL16GRZwcdLJ7OEphlZdynre0gOOjyHJv
         ujZaRQtObDZg00Osbq61G2iF1lvpncSj20QfFDI6SkwIzXqzhNPJtX79nbCN6qQBG0gQ
         Izxae11PiNa5CLM2jAeI0kZFD8VD0vLjezTR/HBuD4Eyzu3QdamyuXiXxw3LClkhlWmH
         7JqCodVrKkUDy012N0fWNOP1P9/Qi5EKKVCpM9D0YK8/5KPhL8oGle6YDkSRGQqhfvbY
         OFhtYlIQe06kSzk74zCJrob/gH2iFpgME1GICArD4tboRsjHP4kZfFPAY6+s1GSONlsF
         DdUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798144575; x=1798749375;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gWxRVs0PJkR754AMgEdrHVAD/nizgm+lqFjI9mowPSY=;
        b=c+m3/bMWY0Ss8cDRpvB3VD/37pht6p9LgtEpKCyIGXrnTwVDlWfXgRa5cOBTkr4VVi
         Ets4hiEtMlHapEyfEzQJNHhQTqt5Llh9P6orrrVoyBresGZho0DSq7xYlbNbzkWYswM0
         n/KEyIgJp9HapeYHyEJyYLfRyKEoAPpL7HNuhRzqiw61+lGCyrAbY6tU7eqeCenQ752f
         GvsTGVMNhmN+q1AdugoU5ZReayj3RKvIqJSItF4v+hf1klGpDJL/kuFwUWZhsVK5Y8I0
         7aIKFidoVoVbPCItzGjPX2fvu5kWAO6plV3uIx2/GQRgeCgtTqoPVzQ+HtduOa1x8fuE
         h+hA==
X-Forwarded-Encrypted: i=1; AL+hErGuvey+0fv9nqisfsXJuhWcdjgPZlJ3XKZdIhsKP8MikiJFwVYNU8ZvMKquuy+xTbn7XoAUlUueNdQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7F8aSXrXFNF0hgR9DNZw1ZL7q0oRr1U0K7H69BwKEm20X4dOj
	fpGucfV7r/REKKvx+1JSo8Yw9HLeS4J3SHE65MUdawm7qrNVAirOE5xQFfVDUw05WA==
X-Gm-Gg: AZFdTZdsDju0pXJ4t61ftg8iMgxwMgUDcJeRiXSElvvhqXVsvJj8FnMnXKS02aQJ5Dm
	JvtcH6Qg3pQT7WlcHaZM4uzDzgp1DaAn7TpO3uunyZJNNpDoIt78hSGDB/zRyNJCQA393thARpB
	Wd6ARsGs7tkyDJHk8j+M51vgoRs4zr4nat0t5WjMY02G9Xv2n9Rn61cn4QJQ7IR/g7vmZsKjeWg
	rA49aAmpKlPlNB/V533mmlA3df1V+i2RbhW00geeyy6/MBqbjb6B/9dUpBaOfs/wxA3tm3/K372
	ueWH6TX2XctKFaTSXaWBMAD1h5OBex7elBPGu8gpLVMcRKDqe6AXPQcChPL/P+RcJSbErsR4ETa
	DWGBHMfkYcmbvvkMuNpl52dP0i5gwESkDBNiiW2otFQhnV/n849cTTQRAGiY+fHzLGOFIz7YcOt
	vDqMHSWwz0miMA84bzdndAHVLAnUQghRQYb5Tb01kbQIDMqtybxFuhuvKQIHlXqjc9jADnA/Hi1
	BFY+/uPcXGtK9GbnPg2AMqH3Ib0GQpKvK6GkcDkIOEP8THl2M45wnPk7OqEPR4+WD/Sq4HJ42o9
	cEsIhsbHCDO9WLZNudqycIYlFMnY9ZG6Bfhjs1LPDj/SirxNrRjCmLlBtFmCZs6nSJ8RGzpJ
X-Received: by 2002:a05:6214:459d:b0:926:4d2c:aa with SMTP id 6a1803df08f44-9264d2c011fmr169879516d6.40.1798144575409;
        Thu, 24 Dec 2026 12:36:15 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::83b6])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef2f49fsm143087776d6.25.2026.12.24.12.36.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 12:36:14 -0800 (PST)
Date: Thu, 24 Dec 2026 15:36:12 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org,
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
	Chia-Ping Tsai <chia7712@gmail.com>, yphbchou0911@gmail.com
Subject: Re: [PATCH 0/2] USB: Fix resume of SanDisk U3 Cruzer Micro
Message-ID: <b9ec8b3f-6836-47b2-9c85-d1712a7e44c3@rowland.harvard.edu>
References: <20261224173342.14067-1-cheng-yang.chou@linux.dev>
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
In-Reply-To: <20261224173342.14067-1-cheng-yang.chou@linux.dev>

On Fri, Dec 25, 2026 at 01:33:27AM +0800, Cheng-Yang Chou wrote:
> On a RPi 5, my SanDisk U3 Cruzer Micro (0781:5406) fails to resume and
> comes back as a new device:
> 
>   usb 2-1: PM: failed to resume async: error -5
>   usb 2-1: USB disconnect, device number 2
>   usb 2-1: new high-speed USB device number 3 using xhci-hcd

Does the device behave the same way when it is connected to a Linux PC 
rather than a Raspberry Pi?

Alan Stern
