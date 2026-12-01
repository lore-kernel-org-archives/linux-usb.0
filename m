Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796158515;
	b=o/ypVWNfO8GtvgJ21+KVc/BjUDPggPszEt1Wt26cKYRY45m4/8VSglzwy2k5HJKwu/1l
	 85ej1RjdwF3HeunHRsCN7g1h2erolEm8eS2wyXPv7USx1B99p/nSvd2BRSzDkYekIbhxv
	 w+KZ9ait7aD7z25KXKKx556sp64gSSthpGL1Kf8vRavyMJ+Qiwp+Sib8FsoGnhr64Qp7g
	 DVEZ3O3Jh7R8I2E5MoKVQ8tZZfBh7iylI0OhixsSa0W8bR800u+TDNu2yqr44qvpSYh32
	 3F5EzW6vgS5tnAzTwgpYNdEsLYjM4WUT+eYiPOCpwK0agkO63LSikbXsRSgPud176og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796158515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=JWzUAcN7uZee1fBUrU29TfeV7WKZcMnbdW+vhHI9TrU=;
	b=E7WFgbJGCsiiK8qMwiK7iq4/Pq7I+ZltYXgxbb7VhXU+5lWw8NXE4/t7PzUwuzuS5ZLz
	 V7B6iZWaMoc1naB3zrIbnNJeQqiHo1M2+CMqwJJxKb7jtqw+yhk0Gj6DAAzPMAadc0Pt3
	 obPBm2O0Tp/iN7ROrLVZQe4pAe990qwQoOUrCwx45vBzVhQ28faUnH0KOUiPcqP8kd3oV
	 HjG50BfPMyKnyFlhRIi0BLwt+LnHiIDtqgw+mo3UYt3R6ua3e14IzdXHR9JMVutyw+pjz
	 q5+dYufXnxQhcPIPl8Eg6sISKuQg+AFbZtOFmWXqLgMzNG37u3byAPMPSw7PuIvz28w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=A0peCnH1;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30766606A320
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 20:55:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30766606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=A0peCnH1
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-53644ab1f7bso104721751cf.3
        for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 12:55:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1796158514; x=1796763314; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JWzUAcN7uZee1fBUrU29TfeV7WKZcMnbdW+vhHI9TrU=;
        b=A0peCnH12sEMvje1iVmYQm6H9gr6wDOwjHQsvGHThtM/O0Nz3b+N/rWqgAoUkAXoD4
         w1BoQ7np/ILKMd8HYH+oZ6ERVAMx79y7yNMi7P6pvroCfo/QOd1yeSxnyIUWc0MYDIom
         y2hhTNDymwjm8UY3umboh/4Ys9RMnur/C2GYOcqWHZYI8ni61sErAtdjQCWQmRQ7Pghz
         CkQKTJhArvh7xyHfZIGZTQ7obgPe6CgNZ+gqvyrN4/ojTJCFA24gN3p0pG8MdDtXX2ai
         +xsyjhYO4bRugTisEIDX7CJwh0up5HMp2DKa9lKVkkh55FwR50vw7QT3G3qbRh/I/TIL
         UaqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796158514; x=1796763314;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JWzUAcN7uZee1fBUrU29TfeV7WKZcMnbdW+vhHI9TrU=;
        b=MDfE/+5ueAPNt4sL6YmM36qm2Puv48lClfLpdW0RZEL+zqpM5BSBbUY1GR37SkA9S2
         ZLQGHF6+UQV+YZlFaEIzmEVyC8r+QxPj1Jpz+FMZ5pT+CzYEfQtNnLDxlWJvnitWZw7I
         FDloKm6Ab1QQ5wNdLqbsFyO2eGDsmWYm9HGZRVHksghpESXNT+odtIe9mOjQ5HnQx5w2
         ovIw6xe9AzlN+9hh14mxSrKN5KM5V7fTFqNFYDgOXvsQDRXv5rWaxQjkJFuiEVzbj/7U
         OMA/Tp27OSN4Cger8+q9WIn+SylCw3Aq4m0z7bRSx7pKBqws3h+dP6IxQj8+DrYre5z+
         XGdA==
X-Forwarded-Encrypted: i=1; AL+hErFcLE1YkF/gPV8YKYNlbup0KEQ1/q76dJP96EQPp+GKecxnzkbho4xBDUQwlIMrP0RxzrTbAVVTVIo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8xUHKsJ1ttJH55B0hqjHOn9ozgbwbXRYhK6SyyP0eM++RDfPQM
	ga4mPw5yRHOJW54r1L1h5OUiePLd97Q15fsNhJOpElfVNCGa7/o0kBVXNhiiRHR8Ag==
X-Gm-Gg: AZFdTZdm6YxJRHjw1ORKR/2onbt7P4QOlgT85JVw71TKJpqhex/iMHBHdj2PB01zqFe
	8rC4FgJfFRvN+EfmW3kUgIJnuAkK2cbD6HGwqT3A0Id9G5EDGST/Vn+jswCfXME4ZTTqGvRVXx9
	hsN7LFB4NoefLSVlsCbZKVnhpnXTxOkCIT0zLfUsVZX+c37TrYxEVWl2vLkCgGnTYbv4LVGFgPG
	uu9hx61PTLyXoc9PPjSRrzduH4Gi5BcSp80w1i1I41jmGgy7/BkTFN1L7+o++9c4ggrxR6oTaXL
	nO0gmXGtmanchy0SXgxSjRZPzTT4guhC6vRc1n6HYyI4mcWcwydtE47ytx8od58Jl5ChkAbxDzv
	bHoOUBSfnvInTiRH/BduA86VaeCI17mVKnczIvRXtPlUDuGsOEnoeBUB8rUJXeRCrhNJykebRZ9
	EaOw4k2o4i3bWxwDFSGyZgaH/NViF/+oDeDehxWGdckVqjIsKVNMExsTTOi3KqSXDvV6XEek92p
	kZuuS+9QiBQ2hIVwRXD14n15hUgA/Lurrn+8JZ7DOaRL2PmbYAZ7Jru14jYHt+bkgTfw4eWriJA
	ftLu8jUrtZSlZiuF3D3k6eiBJgs4
X-Received: by 2002:a05:622a:5984:b0:55d:2fba:6e79 with SMTP id d75a77b69052e-55d76a4ffa0mr709387471cf.34.1796158513878;
        Tue, 01 Dec 2026 12:55:13 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::9a34])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9213479655asm330998686d6.4.2026.12.01.12.55.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:55:13 -0800 (PST)
Date: Tue, 1 Dec 2026 15:55:10 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Artem Dinaburg <artem@trailofbits.com>
Cc: lihaofeng@kylinos.cn, gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org, usb-storage@lists.one-eyed-alien.net,
	linux-kernel@vger.kernel.org, 13266079573@163.com
Subject: Re: [PATCH] usb: storage: shuttle_usbat: clamp device-reported read
 length
Message-ID: <5e690176-2e2c-4166-af06-9a35ff190173@rowland.harvard.edu>
References: <20260822194728.4151923-1-lihaofeng@kylinos.cn>
 <20261201202442.32470.17876.05-usbat-length-followup@trailofbits.com>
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
In-Reply-To: <20261201202442.32470.17876.05-usbat-length-followup@trailofbits.com>

On Tue, Dec 01, 2026 at 03:24:46PM -0500, Artem Dinaburg wrote:
> On Sun, Aug 23, 2026 at 03:47:28AM +0800, Haofeng Li wrote:
> > +		/* Device-controlled; clamp to the command buffer to avoid OOB DMA */
> > +		if (len > scsi_bufflen(srb))
> > +			len = scsi_bufflen(srb);
> 
> I rediscovered this issue independently, with AI assistance, and was
> glad to see there was already a patch for it. In my opinion it would be
> better to report a transport error here instead of silently reading a
> part of the response:
> 
> 		if (len > scsi_bufflen(srb))
> 			return USB_STOR_TRANSPORT_ERROR;
> 
> Combined with other bugs, this one can lead to kernel code execution,
> so it would be good to get it applied. It has had no response since
> August, is not in mainline (19cc08c1a6a6) or usb-next as of today, and
> still applies to usb-next with an offset.
> 
> The patch could carry:
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org

Sometimes things just get overlooked; there have been an awful lot of 
patches submitted in the last few months.

Okay, if you want to submit a new patch for this (perhaps giving credit 
to Haofeng for his earlier discovery), go right ahead.  This time I 
won't ignore it.

Alan Stern
