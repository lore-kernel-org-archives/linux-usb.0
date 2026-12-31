Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798717195;
	b=orBVUXxqFDsmbnIXF8QWlbwBGbyEmmuzPODS8m94qri2bvY6SE5TWbxY8ZO/LkPpyUsh
	 eAr/Tb4yK7bppP5JhMCHqa29Znap6w7z/jWfmcfARP+7TxtrTMhVyv44AEgGsd+jXHwDZ
	 SIKZv0+e2XZB/R0rhNz6F9Qtnf4XRzVrQFFVy+DsJrnBIV4SvZdiquSCSN84IXkcExAxO
	 bk0GwtSRq6yD+Q/Qni4mI/ox8OKpyshSds8+Ai7+Qeii6XXSXIVZyiYGeOoQ0ET1mTwny
	 gNIh74UfMY2l8GgCqvlc7R7moaV+b//6mV3GpI8hgCCc3/TkPanc+80qk2cSj97FdOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=sL1t2dnVd9gQPLFo/L5RQLwHCUq13WGiGI1cnAK9bCw=;
	b=yjbDmaN2sIMpFVqInGkV3DQ9LcYg9l2FYK/zkoXIOuNOMVBMoMutczTii/UwTG8+13bb
	 zt6rvpSTsua7Pyn4+7VVQbkW8r6C4AuV3d0DDpsC0Y9NWr9Dfo/RyAiR5gA2zZ9XT6GKN
	 kcYsgqlXLeP21onasDDIbbU5xQd6+zzb2NBmxlJQGiEbqwqdXvFG2uNcY4v5rsmOkXxCc
	 1/kkpK89azmOBC4GB3+v4TCuA/k2n0ntk0Qu+LkhK4Y+FpQcbrXUkNUwh2YLLlbqGWYID
	 pR4Fc1vQgCmCV5WD13AhC9Q4fxafCJ/WySR0448k/+3kjeIa2Z4k0ZihOzJLMJI6hbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WjWCNJK4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6E7D606A31F
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 11:39:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6E7D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WjWCNJK4
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94c9138f7edso1001992485a.1
        for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 03:39:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798717194; cv=none;
        d=google.com; s=arc-20260327;
        b=ScUqzl36y2v+Rpzdd4275GbVy9NQdyCnuCm2YqwlFEFTSOMIbTH6+77ApSl2UgTsI0
         ipdvpswA8kjmYvq1TeT5hY4e+3fOutWUfQ2yn7YBiNtqcwMcPekCTungH53+MEEoqx2B
         ZmmwuMwj2NglSKZppJZjNPg3WV2WUgThuC8AtaoH1LA+TyMIUDRCv/VufNViG/to2H+2
         6fSAJH6CUyUPnpCf4C09XONVt2LTt/kyMNMJY9lAke46n2+2aGdH55yMiSKw/HNBnCvi
         jZ+/my+qUeynTz4ELQsMTtAIgpcN6f/+c7Jn7K+z/4UPgA86KPW+qUkYEem8bmBzwLHi
         sv1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=sL1t2dnVd9gQPLFo/L5RQLwHCUq13WGiGI1cnAK9bCw=;
        fh=w+hC6YsC1uyNh7jCEqfgAwSVRJ8DGGcgENmKAZSK1MM=;
        b=NUlUYgaRvp1Hts57BqO0EzXFXQKfDDJNJfTY47hUhmDR6asXtRhDt2wbYrmysWs6Ws
         ClEXORDd2mJgkb/w+Hi+DTltKScEeMsv8m9rgu6aBg2l0IWlcoGUUJKa9UyomRdu91sN
         v5TLSUy8NJAgVnbSr5ppmF5Zslyi7USPz2+7o+K8RydtT/qmh0+77S4iGEYdjVSB1Ipc
         kaTVZbHdHwb6GUihM9Z13Hd2KNjJEyk5s8qWv7ePFqPxiQjrS3TQLgGZRPEQCrPxLAQe
         KaeFtQztq9qbh04CSxERQLjBm0r50ZKE1Iw/rE5I85r7UMXypaBO+gGAu8ElNST0Iu8W
         +raA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798717194; x=1799321994; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sL1t2dnVd9gQPLFo/L5RQLwHCUq13WGiGI1cnAK9bCw=;
        b=WjWCNJK4gLwek3N+VXGwkP67wLkFjed4t5fR/dJDVNgMMDRUD7zsIC6sUL6yIs+/r9
         CpYUU1LwaOq3JafL6aeIS7z9WXuqhuoXQuanU/mibOgFRSVIQEHVvFRjve32mdN4VcP1
         lSR9Ydkv1Ymgk7CW3sPvrsjLMwOWJizX2Zurs1CU85RHEf3o7vK1CIXY52/nRSKFvB5l
         /487WrNMPxrJOHfrZu6sOfy52TuNq+jm3pAPyWTLaciUwKqUI5DCZltgFN/IGT7TosJv
         CnKcF9gqxfQM9/U+vlMZW2qXmS7Sr531jWHIdx06ov0FiOI7GV7MgSGqkmT1AzRrIavr
         SH4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798717194; x=1799321994;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sL1t2dnVd9gQPLFo/L5RQLwHCUq13WGiGI1cnAK9bCw=;
        b=ABKWYojcJWfHMf6g3AHE/AZuLlKCjNDsuu86Y/cC0QqUHYIERG3L94V2ScfQ/Otr1l
         SouBMyy3GflTEDnhlpzC03f1JfEsNvJHsf2f9ILL3g1I2o+qRe9W60HQhWOfqxADiD+g
         4TT2AtRLCrB96qfKiEmS/t744NcLbYKrigJ9lNLJb6X9GAdlIXFUf5HqRX/46AcJoqqb
         5j83LwhH58QKtgVboWd3+8bI8fDCxWBEHHttiY3PodmwBJNrO31L9YPQR4JhXIzTTlZu
         xarHgQl638pVi0iGlqGbrSq4AgE5R6mPzQcD1RFM/+uEFaA2rBYFg0nyJVxUNkAa9SRL
         vn9Q==
X-Forwarded-Encrypted: i=1; AL+hErEaojWGmo0mNi/N1ANhGGUYd5RdV6FlJsNic7MWbG/RQGE9Nxaif5Sr+ZmndBCLzEaczKpK/qz9CjM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtCfu6jXDCn1jIYB+h6eyMW251n7U2nJrpFpr9viuBEwTgzsB+
	JvZemHK64QLYuL3FvOPm3y2ika6fheW6vk8h5/Sx222dTd3grA2LPB0ZJ9CU/4aU+RrrgNyAsV+
	HUa1Lolqg9mvPpsfc310ZkyhxgXzKbfU=
X-Gm-Gg: AZFdTZchvz6WQU+RWdJmtniTWj+TrxJaZz/wzyMbRyyphx+/wQZQ4I9hqrDObeaPaNL
	cGsna133SefF8R1xqScVVpzOsJnz40bi/lzwBGnB3BRqNI4NFpq0r58B+lXl6pVabHAbl7TRrMX
	02yGBicff2PkOA/7qOMymVIJ/kB7WeLC6ZeIit2ELsdKRpEuW/OT8AyVD6UawUB/VMfU1P53Zcr
	Ony+oibyDeYeP4F3/PaEnaH1c4PKAkrS2VZYZPhxTASJXs1v0D1UL0ceuAZzCQ97DrsDkeZHmzT
	HcgRtgVmooq+FwAdeGpa5ZlaQXejQA4HktVd2eGbgQhvDod6/6/amKPNTSDPftG3IYhRYuGsfFS
	eG4JJTY6eU1P5qkbfUr/IE5QS/dGZf05seiOpTpCTOFOQPno48kWoFMCqmrEJYGRWg4zqswZ5GD
	sFhjKt/HfLkozn51M7PytLTAK2X/vg1dVqXhQu
X-Received: by 2002:a05:620a:4556:b0:93c:c2d5:1ae5 with SMTP id
 af79cd13be357-956278422e5mr5030187385a.7.1798717193562; Thu, 31 Dec 2026
 03:39:53 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221104316.7654-1-j5musyaf@gmail.com> <e542c5bb-e5fb-4246-9075-62b26cfc15d5@rowland.harvard.edu>
 <CAExbPXh30Vo7BG+DhE4pmufj5QAOA6-eNkuzbXSMVx5B-UUbxA@mail.gmail.com> <f0e23a48-fa9a-42a6-91f0-de8b24569a68@suse.com>
In-Reply-To: <f0e23a48-fa9a-42a6-91f0-de8b24569a68@suse.com>
From: Hafidh Musyafa <j5musyaf@gmail.com>
Date: Thu, 31 Dec 2026 18:39:42 +0700
X-Gm-Features: Aa3M54qgRZx1ZCsKOU7lvv45d4u2o3CcCYCDyVDitz_D2f25Wl5xt90CpKTL3RM
Message-ID: <CAExbPXiMDieCoh6+UeNfOc+A5cJu=XfvoB=wAx4vXd8yaK0aLw@mail.gmail.com>
Subject: Re: [usb-storage] [PATCH v2] usb: storage: Ignore UAS for Initio
 INIC-3639 (13fd:3961)
To: Oliver Neukum <oneukum@suse.com>
Cc: Alan Stern <stern@rowland.harvard.edu>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org, 
	usb-storage@lists.one-eyed-alien.net
Content-Type: text/plain; charset="UTF-8"

Hi Oliver,

On 30.12.26 Oliver Neukum wrote:
> b) there seem to be firmwares out there that have a race
> condition between READ_10 and TEST_UNIT_READY.
> Could you test disable polling for media change?

Media change polling never runs for this drive: /sys/block/sda/removable
is 0 and /sys/block/sda/events is empty, so there is nothing to
disable. (I checked this on a different machine than the one the trace
below came from, but with the same drive and enclosure.)

I also went through the power-on usbmon trace I sent to Alan on
Dec 22. Up to and past the stall, every UAS command uses tag 1 and
only one is outstanding at a time; higher tags only show up after the
recovery. Abbreviated, in seconds from the first command in the trace:

   0.935  TEST UNIT READY           -> GOOD status at 0.945
   0.946  READ CAPACITY(16)         -> completes
   0.946  READ(10) LBA 0, 1 block   -> no status until the timeout
  31.181  TEST UNIT READY (after the timeout)
  31.200  READ(10) LBA 0, 1 block   -> completes

The same READ(10) also completed earlier, at 0.903. So it works once,
stalls about 40 ms later with no other command outstanding and the
last TUR already finished, and works again after the timeout. That
doesn't look like either the tag limit or a TUR race to me, but I'm
happy to test the 75% quirk if you point me at the patch.

This still only happens when the drive is attached from power-on;
hotplug works fine with UAS.

Thanks,
Hafidh
