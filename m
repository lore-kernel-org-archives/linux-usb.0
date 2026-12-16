Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423450;
	b=ijlBI6CmlWaoY8C0vRJzShGi111aPDOQBE0bCDa21j65xFi3M/6wCl7gOM7lB2Zctysy
	 5DdyKSlbwYVFPccJ34dE0J/SpcmThgBAT9LBpyga9DiYfraod05aGKFAknMpHYqYL5Xyj
	 GhJdHP446lq82wW1HZ0jmKFRI9qhdhQLHq1j5YQ+cEeQ3544+3O5Y9/CQO/6jVhBEcxyx
	 ITIPhFA72xjT+qiScG5jLtNZSRBi5yYkWQr6AMcYZaWjS0j7MMqx9h+KUD68nGHPsBVq/
	 S9Yxd5KBkx+GK3IiwxQlfnthq2tHeO3knuMOEJ/rrg7KYiLhvFpJLBOW8dsDyeu0tzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=iPjyIEfPEV5nxoAUse13rjGLqJhhl1MWL83KO0QjfEI=;
	b=Ag8cAhxBccvPSfOtIg0AU+keC2UeNjXpbq2/iputoxsg6uF0jKcA4IR8sz74Kjss+SJs
	 2R5FBzGQH97DLgXA6vuqqO81dPYJN5uOERatEYxgdEBaaLzmbPDL+wJtVXB5viaRp6s1f
	 9MBk1IZZ0/k53IH9c0wX0VJOb42lsP0KhdXZD56EzdWj5Od7+MWFHbxQ1Wb+wsT1U83es
	 nkHkPLNI3YMtYstFG7yuPNSnNC8L5WcO4RK5zVhJ0cZiP9ezENKPBzchTGtdqRVecVglP
	 JZ+vLVz0K0jvhGSxZ9wevZ9I4IW6lK+8doCxkGmQu9UG1KnCkkPwFCUP+LmYr1oP8cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=TZL2HOnS;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEFCC606A320
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 12:17:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEFCC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=TZL2HOnS
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so1540731f8f.0
        for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 04:17:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797423448; x=1798028248; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iPjyIEfPEV5nxoAUse13rjGLqJhhl1MWL83KO0QjfEI=;
        b=TZL2HOnSanL4VNGEXbRpo1IekAvCr/bixECLR1pqktADGddQtkwaLJKxMZEx749LGG
         dGychbl+aGnYWSS7GBUtxBhYPIgLTV5A0HxHYet6GzWxQTt7jc/WtnyJ7L6h22D2DKrU
         bmicH9O72djgsSyyd8LvIJAfGQ+m+AADnoRmZe0kVp+46re+HFY3OmlnW8V1H8S3rQ2z
         GFCPwe19m2VQDi8tTqIQWWJY8Q3oVt9rlDkwamjqV4snwQ4w1hIf8vFN8WZdlLSPpMCq
         eRNPcbXS24s2kD13MOdDCv8DEwxqaLNJDQmt7/h3XW9Kck1c8i1G74Yl2J/AocpgkjX8
         ALoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423448; x=1798028248;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iPjyIEfPEV5nxoAUse13rjGLqJhhl1MWL83KO0QjfEI=;
        b=XS5nArLUtJTUa5AkpgLi5srA9pd8Zi5dIFrABxNTaTEe5OGpmcP4bqcbmsXW1+NSO5
         SBGUxOb/CHLh5e4GX6zvB7RpT6FdlnxbzWx9UcQqt29wV5ZaE5+RMM0NNLKIegn45FJP
         YWYn18aDZcy9XA2blY4wi3RNi2siUg3s/NUeilWHc5vIVQp27E5Ow32Jmw5JBpiKJU9H
         0bjQORtxVEt5u5Co7r+wtzcViOzr7gxGgDrD1xSdCqovC72fwYpc23iY6MEy4sz3cAz/
         zhGIW+rR2sO52gqrQIRGsXU8c8qGKIymghRucdJoGTb8eObVQCzIRyTkS/WWEk+FWdP2
         iOYQ==
X-Forwarded-Encrypted: i=1; AL+hErFXDtNl5kCEM7cUq5WU8QLg0DGetoqhJKgcbuOrusct+zduYKRpPww1b+1gGrMV/pIHDqWekswOQ0Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUgHLYTKtGq4AgU2SKFxMv2Vh6x763MpOtYf8b8Kf4/3YtSBe3
	49Sm6geBvZttKSWmSb2gSXv7UoSmFWjKGcGJYI4d/qfc9K7C40HyzgEDVs/rVISBCuPNoLxD7pE
	SRzhyWU0=
X-Gm-Gg: AZFdTZdOxGNWHmwOklhjEF2BiRFTUFtH0P4KwpDEjBF3QtLbNqkQvYEDzKcRaF2K0Sv
	fcWQJo4xZYk1a7bwLIZGY86NG9RTz7z7mJe6YxR+8xbkmQT2p4i5WlBe1p4QLL1VuZa9z2vpQyX
	IE+Ct58zhE6opm4k9MLGMjsuk1FLKx/GxFUwBbme+31C3pqsSwLyCKH0PgYWC9mt/gIKROHAQ19
	QjW+YgzvOqb/fTS6kUUfmCvAZa/az02qTguqca06xOSnsj5aXnZtqbBAF7TZcHJNC5regrhWGlg
	rsJb/9dtcfLF/PcSUYl0sGbb3BSGdCf5VF6q9A/Ju0CDKzsNvLmKxeLxHRi3iVTayQV7p6FxfUm
	BbVMlRQ0YRV7Yit9+b5mWweJx3Tbr9/rGBeDfRroeNWzWu0gbX/QWWJtr8b/c2pMXidF7oflGlu
	4DMbGhydxEbj2jLOb+lbtxlMdk2L7fQY1kT9uUNhHXhAnhilX5LpD96RyxFG7KOU4gufKdDLIi+
	Vv3dzXhukeMhPtwM/vOfXZ0aHUf/29BEndEM5Zcb7N7NJl7EQEZe0AsTLdIPXaxMJ0yTUnVM7gZ
	sfp/js1CyquiUCwcyaaimf3GRgfvChQAoBex7qkGNe0rRhNadYfNArrU/sOUYExsVE2grCocKZ1
	fpvdNFUa5q3hM2J4=
X-Received: by 2002:a05:6000:4a05:b0:4af:e519:cce5 with SMTP id ffacd0b85a97d-4ea7a97c0admr4556229f8f.3.1797423448236;
        Wed, 16 Dec 2026 04:17:28 -0800 (PST)
Received: from ?IPV6:2001:a61:13ef:1201:eee5:bb2c:efb1:eb8? ([2001:a61:13ef:1201:eee5:bb2c:efb1:eb8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm5491092f8f.8.2026.12.16.04.17.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:17:27 -0800 (PST)
Message-ID: <65070029-f2e1-4a4c-a9b7-31fe2187e7b1@suse.com>
Date: Wed, 16 Dec 2026 13:17:27 +0100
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
Subject: Re: [PATCH v2 1/7] USB: serial: mxuport: use usb_control_msg_recv()
To: Crescent Hsieh <crescentcy.hsieh@moxa.com>,
 Johan Hovold <johan@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Fangping Cheng <FangpingFP.Cheng@moxa.com>,
 Epson Chiang <Epson.Chiang@moxa.com>, Eddie Lin <EddieSY.Lin@moxa.com>,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261216170013.11132-1-crescentcy.hsieh@moxa.com>
 <20261216170013.11132-2-crescentcy.hsieh@moxa.com>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <20261216170013.11132-2-crescentcy.hsieh@moxa.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 16.12.26 18:00, Crescent Hsieh wrote:

> @@ -682,29 +670,19 @@ static void mxuport_process_read_urb(struct urb *urb)
>   static bool mxuport_tx_empty(struct usb_serial_port *port)
>   {
>   	struct usb_serial *serial = port->serial;
> -	bool is_empty = true;
> +	u8 buf[sizeof(u32)];

Hi,

I am sorry, but this is ridiculous. Just use an u32.
Sometimes a simple cast where you need it is the correct solution.

	Regards
		Oliver

