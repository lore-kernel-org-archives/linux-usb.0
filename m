Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909823;
	b=Wy5z20AN5Ypsw9eAnVIl+M2EzzrF+mrBYFflOdz5Jm/7I8To029VISAWzPTTMEHpB2zO
	 au6gmemhcdUPEIHDpb+lUKSt/qDT/c4q0+12GOaDkfi8Lo16jkMyZGcZmPhZ0mlcYcZEQ
	 rTiGf/CJ8MIVxsdVnPn+j0nAXDgOc0o4k5wHKPkemkJEKQAcnZId/16nqk+A3Q/OCeEB/
	 ptuqhMCit+4Hp/fIgRPs9/hCpu+fO5ZlFG48XpPpcv9hF4guTuXNq1unhmGGRELE0lWtl
	 r5ZJomxmUE4P0zyJHVlD5k6wKScTbQB5UrHK8+CG8IJvJekN7lj48e90G3uIobTJc0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=C3KshzfYwk/O4na2i+l1P0paqvFZmTU4eR93YIGS1g4=;
	b=EzXuQpYN9gLSSQUQvJ6fEZDnVl8rk1ZWE0cpkBFY12mUMZelNpYw8fPzkRQhXi5giezQ
	 29duE9nqKXDtdM+vxD7lIW1WMmXZ64/08H3MKY5B81xanq7Eu6A1DU2CGuSehnwx4IacZ
	 PPXVZ8qWmIfU/mgKmALQ+WKfgZUj7YWo0NXWE+zxFCQNWRaszn+SbIlTWpbRLLR7bL2lM
	 yDCMcCjd1lvMnBgcHNakE64Wjdjb19V+villoZlDlTZCWSehHQ2cgKg97FBrklQr5nx74
	 /QTQfrvRrrt311M5NiADadKvwnOCHOLKTrXo2vIO/jTLoZa4AWTwYv58sWyxo+ekNxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=ig97droH;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 731F0606A333
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 03:23:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 731F0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=ig97droH
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55fd7f75ff2so3666751cf.2
        for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 19:23:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1797909822; x=1798514622; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C3KshzfYwk/O4na2i+l1P0paqvFZmTU4eR93YIGS1g4=;
        b=ig97droHalGo6aU9Q9/R8GpBw/adsCllx7yq7X3pjL7SHSAwpjg99sdk0EuYxXz2mZ
         KifEcvy5o6ZGzms5McaX11w/q1rLZlBbVRT2P7STiAdzO9xD/sd+GPUeQEkTV/aEKhaq
         GuMM8zWX6gd1CD3OIEjckC5HAQlGioiybg0eXq4Rc46ikpZly2FDakEDfosjqP38zCuN
         Wd0xsbgJ3HylccbZn2rQ94047HO7r+fvquCVcsbPy7BTfMWYG0EMMA7BogczmgTj4xk8
         GirlLvj9FlGqH8UzodLX8c5dhqU+bofNmEUqb4+Z2FQE9XILebngv+JzBj6G8t5q6pgn
         xTqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797909822; x=1798514622;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C3KshzfYwk/O4na2i+l1P0paqvFZmTU4eR93YIGS1g4=;
        b=nlSF8R4lZm9RXF6bRZH1pX6y9AiUSPsQD/Vw5AfNwdTeu5tAXZ5vBsvamLXPFncLP0
         qiYCHidSoYYxf3bXIwcF6umn+aOTTjdr2LwTr8AsXM5Kq/0QheT8CUL0kZib2zscIabi
         Ln4O1uFPkWw5uuqeEfbJXyyOWRIk0OSlyx7lQeTvUJKGlG8CZ7ZWH0J8/cf50F9s5QI4
         IV0oL7sBRmKc9PrRc0FVtIqCcCSprBxN0v+za0yidk3sB5zIBX0g2IehgDLJ+3imhUYG
         mKmONFa9EzNN+5lfX1K/a/HAlZDnv3WPKL+LTRuublsXH+NZcunJqIaEummGuo9RjlSf
         PDIQ==
X-Forwarded-Encrypted: i=1; AL+hErELguuicLdRCFZZhvKpaKnT4Uq68kOAHYm67ucy4jw1KPD7QeTvmVnBvJsHNOp/gzlvXWsfcC2V9Vw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFh7RgQTeVARR1gLYtbtFGKcXXgzHtrv2hfZ85QGGIcBAiad7AS
	IzV2pXziTqky4V9pSR6REKN4T/354xrVHagbt6shj9yHz+9/dhJcbkk/pNes6iyAHQ==
X-Gm-Gg: AZFdTZdy+W/RdEwq337rJDnomAN9juCBCqoK+kHLRh4mfKt2vR3PJw5Geptx0sQxPSm
	j7Ww7bx/5xZpz7+8eEQctsaeuFIovlFTP/HW+RWUlh4875T/mQ5DTf5IjzCdpJ2UICrKDV8NzBf
	I7vwE7+IJBj4Qt3jmmIgcpCPB3l3RMDu2EJdnU4j4jnLYKaLF5gg5a6BTXQxPhkXAW1yQmfGApm
	NiTFtq3jLZzphCdjSAkmoCbfo5yp+reqgBYHCRL5HUzev46D1G31G0zvXcMv0hWbJG8QhcvOSlH
	gxRK7W6Vr8pNGVveyPIYirwZ87ADx0Zo/Uogp3nPyqXC5mbuYyBQV+AxXh1r/cDwAtv63WAcfju
	HfNrtvW9kYHWcU532MIC4etTykjrN/+GkwUJP6V16ll2NNbG8OqVTViAR8x6HVdrUuVyi6+G84B
	av6VJrJQVJB3AJln6/MIanbneplOCGMtUWVMpc1L+qdqGmlJjGM+69RZvihmbPs637+LsbQ13CG
	cuJwUntSoGdUSsV+k6vx/oOYEa+L8wnJpUsPno2QFinbBsV+g9HI1cr+slRroDhmrissjxBpheo
	KL54+TGV3TT/BRyxxB0Mq304ym/fbbXdMKrdIroMKaxjtkfJaF0=
X-Received: by 2002:ac8:5e47:0:b0:55f:cf8d:7d46 with SMTP id d75a77b69052e-5608f45b66emr16507661cf.37.1797909822312;
        Mon, 21 Dec 2026 19:23:42 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::9a34])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247821802fsm63839406d6.9.2026.12.21.19.23.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 19:23:41 -0800 (PST)
Date: Mon, 21 Dec 2026 22:23:39 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Hafidh Musyafa <j5musyaf@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, usb-storage@lists.one-eyed-alien.net,
	stable@vger.kernel.org
Subject: Re: [usb-storage] [PATCH v2] usb: storage: Ignore UAS for Initio
 INIC-3639 (13fd:3961)
Message-ID: <295df510-29c2-4021-a302-3985d14fcf63@rowland.harvard.edu>
References: <20261221104316.7654-1-j5musyaf@gmail.com>
 <e542c5bb-e5fb-4246-9075-62b26cfc15d5@rowland.harvard.edu>
 <CAExbPXh30Vo7BG+DhE4pmufj5QAOA6-eNkuzbXSMVx5B-UUbxA@mail.gmail.com>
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
In-Reply-To: <CAExbPXh30Vo7BG+DhE4pmufj5QAOA6-eNkuzbXSMVx5B-UUbxA@mail.gmail.com>

On Tue, Dec 22, 2026 at 07:57:03AM +0700, Hafidh Musyafa wrote:
> > It's not clear why this should be solved with an unususal_devs entry,
> > given that the USB-SATA bridge works with some drives and not with
> > others.
> 
> Fair point, thanks for explaining. Since the problem only shows up with
> this particular drive, a quirk on the bridge isn't the right fix. I'll
> keep using usb-storage.quirks=13fd:3961:u locally, so please drop the
> patch.
> 
> If it would help to look into why plain READ(10) commands stall with
> this drive under UAS, I can capture a usbmon trace.

Sure, you can go ahead and do that.  I'm not very hopeful that it will 
show anything useful -- but you never know.

Alan Stern
