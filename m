Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798823329;
	b=U1YefIIEJLMwuBU5F9VLpW4XGanl1HDsTU7dXakG0AAvqzIOPx7tKpairYcWb7ZALUwQ
	 cGJhGXQ8GagCHt9MFEPi713+btYq8lPxk5hJh43A6zW8gJll3QOBSEWRp0xHnjp1QTY+6
	 LKdvj3Sk+ZDBR+3MhCsQFmMSytTV85k9Gl6RC8CWK1O5w2iodjYLkEBGzd7o9M1F/xHtX
	 JNe4Az3nvg1o7cF0xlHaCf+NgfaUWpT7+XEDlZOaodLHkOW/0fepyTPHLy2XT9EGKswrq
	 WlcweoReCqBiKE64iYlm4vPBx4ie9r7xhP5FlXHZ6hBTYimS2ylcqKWp895CVcYaIuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798823329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=WTHFjA1Fen8yb6OfmiyUO3j/MzOEr+bxuPmJElmz+OM=;
	b=xmI2NanbX+SlFHKd1zJBmpYcgaqu8JcCVZcUZofky9ehniPs16PP4faOcWaQ1YN/NfxI
	 cgZ1hQUzxY9RKDv5fUT6+De3HkLkewLXMwlEw4ypeYXf/VBLrQyMEFKBX6xnKUkJapS+D
	 o4ZMtuY8S0FzO8Y2o5W8S3zme/bnkPEH+1QbqQ4sCcezlhCJg/X2gjdxZ5GwgYFCtGvUy
	 4i17F9OW1vS5iaUGEYTwF04cyPInPpWAgzL2on1VfH8pcZqmZ1BB0OFDxhEFsPFFoW7Ah
	 ZpWRHpigBmq/X2nnySjr8nJ9aFAgYKjzlxL3vbHze729/CX2zGISgaFHy4dNGcDTztQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=kgCxb6k8;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E512606A31F
	for <linux-usb@vger.kernel.org>; Fri,  1 Jan 2027 17:08:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E512606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=kgCxb6k8
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-5626885cadfso3178301cf.1
        for <linux-usb@vger.kernel.org>; Fri, 01 Jan 2027 09:08:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1798823328; x=1799428128; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WTHFjA1Fen8yb6OfmiyUO3j/MzOEr+bxuPmJElmz+OM=;
        b=kgCxb6k8j+sIFXAFtVUtq8eCmwXrXAvf/2e/KqLFnJ8hQ7+dRAZRqkvEzN0sbcihlb
         Vtx5TfvlBlz8bkTnfSN+jJPo/a+m7EE6gm7XhBln/RlkyaYDbaDGU8UWPMvQAov5gl/j
         J/koi2US68kgJMCNZBGmtFw0Kq/GqU3X4LlXO2NzVxX9xf3RN+l8oXLQ//gNWdvf1dfn
         aSIQt+kB1yEqOoDC9M+jF9f/ud5U7Co7SEeo9ZquR3uVeGoXLPj7sQswfBgbA9F/qrB/
         fQcllCRiC6vipr2VlMhX6YAyUGhSukdL8wtdLjMAlxtQTX50TwM1h6FRk8Xh//hr8YRY
         COJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798823328; x=1799428128;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WTHFjA1Fen8yb6OfmiyUO3j/MzOEr+bxuPmJElmz+OM=;
        b=UmJ7tXy6TtEyW950jJUROODTgWu6OypXmCNotjdgNbrs6b7zzbssHX1Oq0Yjc6L37G
         zMYrQPL6JBUEMFs5hlfODJL4ZerVlxEPBoGIndwzsXfqNtPCksR375km9ODDEL+RBwZy
         itP4PSbp1JRKJ2SPjQaMksRaCtdUEQAzgw0XPXGVq4VwBwMsu5fLwb69SIuuYDSEKsjV
         FT1loOkGkkelQ2zyUZCFrrUPABzKwSu5kT9/scK6QhY2NbTtMLK9d45/s38FLHj8/+WA
         hGvMv1km1UccEW6NHNxQBg+GG8oAPpQKvbGJAFq93AJK4l38xVre5n4scoMKnTdAcAjJ
         sBRg==
X-Forwarded-Encrypted: i=1; AL+hErGAhX4Zb4JwxOyxoxczXaTbR59vqo+C1SnAXG7h5drUadHA2Px13X/oF+zI3pt5Yk7d7PRJzXFc3+4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUF0K4Wq9xL3DOy4F79jMKLv5ippH9ndpPvxKLvMM73kIzwmmz
	lpxxJEkUwB5uMBJM4AbdpLrci2J9Bd1AaIGFk0PMeaH9NpADgS6K6k8vrx7AmjGTFHyPtewWI5m
	wrlZmog==
X-Gm-Gg: AZFdTZc+3CIHL0K3zBPZPKAXSTaWxRtikfeQoGWpG6k9SJ95x9V+06AsbM0S0O/iIkq
	bCTQtsBrDUijeKUQJdFHqclwOlUe7NaWhjkx16snIZP3ZmoBht8dsKfE0qiAWP7Iw1sO52f7hc/
	s+KakIgYB49a/bYvZrYIz/mU460JN8cK9OTscU9fiKFKwCgjpzbb6lIkqqVY6gwuZiisrsw70ws
	39fMuhuFk+80xRwzIX0gaqD4XwiRYwdjFmtfI6FLEedxlH5w24ZlCrchq9eEnmbf/5RX561qtB8
	FpUTt5xAuhdTBfiE1AUG0jZyfRrJ4aKQmNFul3KT3mS6QuQA7SbICxe22SFyvsDrLswqbxYhPq+
	9SxUy3QrgmeBpdDkd26I7DqY03EBXPgr2AeIGg6vR3ox57Ay3NpruTe/AUj30WfxyQ/H41p1jHr
	b1kN+jjVq79EcdWrjQVaElb9zj7NOCpla2eWDtT7khlI8/Qxbt5I4XlpQ6sRZm0NauwtsEvsrCU
	KZq5RBmXO4d7XsmHGrRCIebP07OjQWrLQQOvNt4DkDE0c7GjsJYUh8x8DjNUJgHMkgxjHfCyGUL
	5BJBziXJ8q2jbLBHGlADuiKoqpHR+bD87hw4a3oa/jMmfbmpeg==
X-Received: by 2002:a05:622a:8c1b:b0:560:94ee:96e0 with SMTP id d75a77b69052e-56094eeab54mr583792441cf.75.1798823328009;
        Fri, 01 Jan 2027 09:08:48 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::83b6])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a63ccb4sm322701851cf.6.2027.01.01.09.08.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:08:47 -0800 (PST)
Date: Fri, 1 Jan 2027 12:08:44 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: David Fisk <lord.xidious@gmail.com>
Cc: gregkh@linuxfoundation.org, linux-usb@vger.kernel.org,
	usb-storage@lists.one-eyed-alien.net
Subject: Re: Heap out-of-bounds write in ene_ub6250 ms_card_init() boot-block
 scan
Message-ID: <63e103eb-8126-4dac-aabf-a62f83aaeb4a@rowland.harvard.edu>
References: <CAJiLh+2rTpDc_Ppry7uRDyrfgejttk7zU2pPCveRAr65O+_t9Q@mail.gmail.com>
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
In-Reply-To: <CAJiLh+2rTpDc_Ppry7uRDyrfgejttk7zU2pPCveRAr65O+_t9Q@mail.gmail.com>

On Thu, Dec 31, 2026 at 06:48:02PM -0800, David Fisk wrote:
> Hello Alan,
> 
> I found a heap out-of-bounds write in the ene_ub6250 USB Memory Stick
> driver and wanted to report it, with a fix attached.
> 
> In ms_card_init(), the driver scans up to 12 physical blocks looking
> for one that matches a Memory Stick boot-block signature. Once it
> finds a match, it reads a separate field from that same page, the
> card's reported block count, and uses that count to size a small array
> it allocates right after. The problem is that the driver then goes
> back and writes into that array at the index where it found the match,
> without ever checking that the index is actually within the size it
> just allocated. A card can report a small block count while still
> placing a matching signature at a high scan index, so the write lands
> past the end of the array.
> 
> I did not have real Memory Stick hardware to test this against, so I
> have not reproduced it on a physical device. Instead I pulled the
> exact logic for the functions involved out into a small standalone
> program, changed nothing about how they work, and fed it a fake card
> response with a small reported block count and a high match index.
> Running that under AddressSanitizer gives a clean, reproducible
> heap-buffer-overflow write every time, and a matching run with an
> in-bounds index does not crash, so it isn't a fluke of the test setup.
> That harness and its output are attached.
> 
> I also checked the other place in this same file that writes into the
> same array, ms_lib_set_logicalblockmark(), and it already guards
> against exactly this by checking the index against the block count
> first. This looks like the one spot that write path doesn't reach.
> 
> The fix is a small patch, attached, that adds the same bounds check
> right before the unguarded writes. It applies cleanly against the
> current tree and I built the file afterward with no new warnings.
> 
> I also checked the four other fixes that went into this same file back
> in October, and none of them touch this part of the code, so I don't
> believe this overlaps with anything already in progress.
> 
> Happy to answer any questions or provide more detail if it would help.
> 
> Thank you,
> David Fisk

Great!  Now can you submit this in the proper format for a patch, 
following the instructions in 
Documentation/process/submitting-patches.rst?  (Note that the patch 
description doesn't need to talk about all the procedures you used for 
locating, writing, and testing the patch.  Just what the problem is and 
how the patch fixes it.  Anything else you want to mention can go in a 
separate email cover message -- see the mailing list archives for 
examples.)

And while you're doing that, consider replacing the large block comment 
with something a little shorter and easier to read, such as:

	/* Verify that the btBlk values are in range */

Alan Stern

> --- a/drivers/usb/storage/ene_ub6250.c	2027-01-01 02:11:48.428942350 +0000
> +++ b/drivers/usb/storage/ene_ub6250.c	2027-01-01 02:12:01.074309660 +0000
> @@ -2052,6 +2052,21 @@
>  		goto exit;
>  	}
>  
> +	/*
> +	 * btBlk1st/btBlk2nd are physical block indices found while scanning
> +	 * a device-supplied boot-block signature; info->MS_Lib.NumberOfPhyBlock
> +	 * (and the size of the Phy2LogMap allocation) comes from a different
> +	 * device-reported field (wBlockNumber) read from that same boot block.
> +	 * A malicious/malformed card can make these diverge, so bounds-check
> +	 * before writing into Phy2LogMap, exactly as ms_lib_set_logicalblockmark()
> +	 * already does for every other write path to this array.
> +	 */
> +	if (btBlk1st >= info->MS_Lib.NumberOfPhyBlock ||
> +	    (btBlk2nd != MS_LB_NOT_USED && btBlk2nd >= info->MS_Lib.NumberOfPhyBlock)) {
> +		result = MS_STATUS_ERROR;
> +		goto exit;
> +	}
> +
>  	for (TmpBlock = 0; TmpBlock < btBlk1st; TmpBlock++)
>  		info->MS_Lib.Phy2LogMap[TmpBlock] = MS_LB_INITIAL_ERROR;
>  
