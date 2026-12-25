Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798231696;
	b=WBoylEbzMrMyq9uPh8s/RlQI3Jf9qn5iPx/F1SRxYcFas4rYlSA3ltQs8vbJSw5c/zQj
	 mDzpvF9h+Rf8ajNRcDqroVJOq7B+GsGmuUaGUhULvx2rtkuS71TiRX218yxQd3Y2O7IXu
	 yRObl3Ms+Zc+Rla+4RfS7HaiFMsaqseAFm/V7Ywie34qlKCGV8HYoDWM6Qt7TQg+bG4G/
	 W/UA/u4MGzpd4sv9L6MrYAsHCgsX39VDTq/llrD2j5oXJfrTxYTawd6eMnbY7IMuMmghB
	 9v8WxCG8fzMn2CIKDPZD0IJNbvHQwrylRxkVHAohXsHIwKzKC6UKv6UB7bMjPwvGwPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798231696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=uj99UlIwJU6Py7p84701oXO4TikuGazjyWrDHK6Wa78=;
	b=qZuQTu6iW9soagbHzJxA0QokstzVGDeC6d4fl3+mMzWYea16E1TvymEMDjgLInhd2kWi
	 peRWC6dx0PPjidy9jueqbVV3PCgYPtXvRskTBD+ZJvbJWfShbXdikMLXtOSb1hkgjbXLO
	 oaOA33nTYoTQryXT4PrsyUNfx/Byki6Aa7XqaJlAa4MHheTZzuW1AZvbS/4bqV6WuPFGn
	 qSK6Qq9fWIVB8JgzAAfk94ut6Fl9YqnUVvHhnZQQWj4CxWKesSub5yobsr64REJUWoPVB
	 t9oSuDezbhIEIPPoCgygzleWocRUkYykES/b716xtQ0ygqO/H3kpSoqm2bgrhMnnQhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=R5OjSXqF;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AA3F606A31A
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 20:48:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AA3F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=R5OjSXqF
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-5603d476bc8so41337871cf.1
        for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 12:48:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1798231695; x=1798836495; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uj99UlIwJU6Py7p84701oXO4TikuGazjyWrDHK6Wa78=;
        b=R5OjSXqFoxpG4nbiOky32OsNj9OEOgbxZi1OkMMfwTlMvqcil6T23gSF0k8wUAsCPb
         zeNJu9upUNsYbp8u5mxQeph0hooe1vwp8RGj10wj6uuEaUXUS1H6XWCNMzL2A6LWIqUV
         9fE9lDTupCFJ2wAgBFNN8Mg/D+B61csjjXwHAsS1eyxkplwv2wht9LRDeFe30pxVrSBV
         FTWc+S8D/fasUY8PEzFgXvdoxagAi2Hd0/GyCcYk6AYtPGBjfKc+4LsogkLxTzdVG8WJ
         8NOAltQF37PqPZ9Gt5+D9ConwobNpcogGZPwSvBL23vLBqHyxTkmWPUd7VXee0pDVtAJ
         1uhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798231695; x=1798836495;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uj99UlIwJU6Py7p84701oXO4TikuGazjyWrDHK6Wa78=;
        b=rzobHCa7WoIgwBGBsgSiBWn2aj65sNuzC2OAEoisAU4VmVJSOM6quzVF4a9Lk7wpVQ
         4u+Xr7/maguvt3XQ1mdDuWDhaWDz+1o5NIblOM5B5PTV0AaqiodklkOLm+566HMyp0D7
         vXtQYnO11ww0fTxz5X3rnKRbuGYOYJbi2a3mmji//shbO4u02cw8nKgLdgrQVWfDw8vh
         6dNVTQ2n0+cKoJS8bzdzbaLGUNnk1tH7r7f1eSc5c5Os0wLy5l72OTZkFvUkTU05Ag7v
         fSXWwC/3v2dkbmg9w3negsNPC1Dxhf4+GCeUUW4c5+tsxL4CmoPHC4b1u9rDg5Np9PN2
         vn7A==
X-Forwarded-Encrypted: i=1; AL+hErGHEej5so3rFKG1A3Bl/6SuEzoQL4K2cJAhz+m4+Z1ZfOZKimuWW4xFN+m0ExRUSBiUFl9Ib5YXRPk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTvFWr0i9mPsk+MIivJFYLG5uHuT6Be9HPAdTzS+BQAqYjmPRH
	kA/4jY0AdyJkpcCHrj/Jom8R7n8np/PUxkBGnzXKB7fNzSnZp4k9uMyra/RRC0vz8JksfR4InQ8
	giWBSdQ==
X-Gm-Gg: AZFdTZdyanw0H7U2uVGLt83imD1ytxqiFQ5XiqARCjzzDgwS4EpmWSbWim0aCTyKFJ7
	VJNQBP7s4LtutszudQs8ZoU2buazEpKwNZhmjQDTBhgnafXOwN9wTUrQA6gIRH+9LctuvUiesfF
	1cz3K9Di3tTiQ7n1BAXcGCkUKblf+vOa6HlINVCPswGbCgu3drM0VOwX3MnyKw5JsBd84/a8StQ
	/SgphIwMeemqqcCz4gCkosc1xCkfmDdnKSjjmD4UdpQDIUH6F3JnutyXwi3RIWi7R4IMI5wNH+x
	YPI+Z2bNcb+MbpIrkE4R3sX8gDqPszWVr6BQRKrpNmI1f6kqegA1LW69EfQuGSKBsUmWnNh4S1X
	+1VSvPBTwd+bplBCjPuYnNCxAQ6nIowHP+ggV06kQevzqC9FUMSxhmnfU4vXkT/NjQWMSIZ1Eg1
	ARFOB1rPVEZLkllWQyb/fstdE0eXIQ05GA0qKzhsOUZ4tqaPlp3UXfq3NkJgIwJ2JY9pXrHN/yR
	fJNOyIuxueku+Vu9pqaGrralEQG2ItpKlAUgJSi+d6EhR0SE+QuIYlbqLodrJJLWTPKjlU8kOPT
	z8lQQdRoNEz9/l2Za4TyYulDLERS4ztryyuCh7qXSVK61j98768v2isT08D8wKNt6afGzW1A
X-Received: by 2002:ac8:5716:0:b0:560:7fb5:5bb with SMTP id d75a77b69052e-5608f463242mr193727331cf.15.1798231695109;
        Fri, 25 Dec 2026 12:48:15 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::83b6])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56073e16097sm154419901cf.22.2026.12.25.12.48.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 12:48:14 -0800 (PST)
Date: Fri, 25 Dec 2026 15:48:11 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Hafidh Musyafa <j5musyaf@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, usb-storage@lists.one-eyed-alien.net
Subject: Re: [usb-storage] [PATCH v2] usb: storage: Ignore UAS for Initio
 INIC-3639 (13fd:3961)
Message-ID: <a98d0e9a-544f-4d8a-8f7f-143619be2241@rowland.harvard.edu>
References: <20261221104316.7654-1-j5musyaf@gmail.com>
 <e542c5bb-e5fb-4246-9075-62b26cfc15d5@rowland.harvard.edu>
 <CAExbPXh30Vo7BG+DhE4pmufj5QAOA6-eNkuzbXSMVx5B-UUbxA@mail.gmail.com>
 <295df510-29c2-4021-a302-3985d14fcf63@rowland.harvard.edu>
 <CAExbPXgwYe60GOZkK4-X7yhOLa_P4yG3-04VzV2aRJS3aF=x6g@mail.gmail.com>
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
In-Reply-To: <CAExbPXgwYe60GOZkK4-X7yhOLa_P4yG3-04VzV2aRJS3aF=x6g@mail.gmail.com>

On Tue, Dec 22, 2026 at 08:19:34PM +0700, Hafidh Musyafa wrote:
> > Sure, you can go ahead and do that.  I'm not very hopeful that it will
> > show anything useful -- but you never know.
> 
> Thanks. I did some more testing, and the picture is a bit different
> from what I first reported.
> 
> The stall only happens when the enclosure is already plugged in when
> the computer powers on. If I plug it in after the system is up, UAS
> works fine: the partition table is read right away, and a 4 GB
> sequential read runs at about 400 MB/s with no errors. I see the same
> behavior on two laptops, one with an AMD xHCI controller and one with
> an Intel xHCI controller, and also when booting a Fedora live USB, so
> it is not tied to the drive being the boot disk. With a PNY SSD in
> the same enclosure, booting with it attached worked without any
> stalls.
> 
> In the power-on case the first commands work, then a READ(10) of LBA 0
> gets no data and no status until the 30 s abort. After the first
> reset, a READ(10) of 8 blocks at LBA 0 returns only 512 bytes with
> GOOD status, and the follow-up READ(10) for the remaining 7 blocks
> stalls again. After the second reset everything works normally.
> 
> Attached is a gzipped usbmon text trace of bus 2 from the Intel machine
> (kernel 7.2.11). To capture the start, I booted with
> usbcore.authorized_default=0 and authorized the device after usbmon
> was running, so UAS binds at 8.35 s. Points of interest:
> 
>    8.369 s  READ(10) LBA 0, 1 block: OK
>    8.371 s  REPORT SUPPORTED OPERATION CODES (a3 0c 01 12), sent 4
>             times: CHECK CONDITION, sense 05/20/00
>    8.412 s  READ(10) LBA 0, 1 block: command accepted, no data or
>             status
>   38.51 s   abort, device reset
>   38.672 s  READ(10) LBA 0, 8 blocks: 512 bytes, status GOOD
>   38.673 s  READ(10) LBA 1, 7 blocks: stalls until the next reset at
>             68.8 s
> 
> The same four REPORT SUPPORTED OPERATION CODES commands are also sent
> and rejected in the hot-plug case, where everything works, so they do
> not seem to be the trigger.

I don't see anything especially suspicious in the usbmon trace.  It 
could be that the problem is related to something the computer's 
firmware does before booting into Linux.

Alan Stern
