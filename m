Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069590;
	b=A7YdVxvOvo23Q7FUpy9Eqn0RuKjag/krVDMDuoJUd8v4szVpcOowcU54jejpoGUnUIK6
	 k/5EHWj2QtdU5BCdx9jHuGIxkSm1oGti7c9ytMb98HvKxLfFaMUijDgABb8WHCpPndkkD
	 qYuWgT1ne9yXv4Qn0Y+htZ9S0P8DokKVrB4+M9PsVMIMGfX+tMseWpHAhmJWJwYdfPRpr
	 Sxbxz3W5admBHpaQ0Fq5yyLKjOx+X88wr91I06DV6uGG3vG/wS0Vm033T0XD2zcPD7BeA
	 u5iphNIQqJ843WbUJxVkxcEd4w+PBGtZOymje32RCmVmPzPyanqDf/ExCpFXHQ8mvEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sEQh5bzbd5J3peMFpcQFiNlUO6AniD75a+qvEAe9q7w=;
	b=hCJR3loVJGjkL8RZ8gjnTO1/NwJ7p+7g+tFPH0SPxOtbzdQFdiwLeJUuL8T6MXZeHZDG
	 /3I4bfgpDjhJ7ZZPdlpDI4iLfH853bHsPZfkTloOapUs4x4HN22i8E005wTHq7CQk70sg
	 Op1jhEdnHm0vQ8HXQLQgKEJ8F0bmNZu4yclSSksrtSUnffWJIMW6ehp3IpjowHK6f+4ow
	 PW5nAW0XTjlZpRSneKymfW8pybazxIAR+ddzmqw4xjnD6qxwO4+7x6QQ4FdUx92tWYhCc
	 ooMiD+jy2ItANKqAggxnMz1vLjDNsYgwOvAiZrWZeQQ4LFxi5gKW0Dqe5LvgXca/QEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zPjhI5SY;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77A66606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 09:59:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77A66606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zPjhI5SY
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso3686657c88.1
        for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 01:59:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069589; x=1797674389; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sEQh5bzbd5J3peMFpcQFiNlUO6AniD75a+qvEAe9q7w=;
        b=zPjhI5SYaQuYJirK1602rmbOjyeIMM2zqqK2CtyX8tuIkQAoBqwfF4+2ggCIg0AaV5
         bj2TBBaC7VlIH0CUprJxhbsvo0xd4LovVV9I8t03Itw8WTSkLYl4H6+kj7M55MOzDHwQ
         t7C/EyyNyfSq8OfVbYm0h8gPej5E3kPnTP0GGJYpNOFd5sOtTeQCX9Lh3tjQBjM8EbLn
         hHyykOsUR3wHI8viSJBKvRB95dx2WcUYetFAS29GHIgmNul15yy426LHUkz1jNXuRSXS
         EsANBr8GAsJm1KLVfsRRm46UOvd0BhtcxCJD7QjTOy5j0iLhalSTNb+9VI1RX4+QnMyk
         OtcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069589; x=1797674389;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sEQh5bzbd5J3peMFpcQFiNlUO6AniD75a+qvEAe9q7w=;
        b=GdEtcEyGPIaNowvqauLTJ4JoEe1ACALz9L59gr4xTQK4FAlkC92wfQLg39jjlikfA+
         ObESW0IOiMObCjkBQWRzrJZckrqg28yblg4joQe0ljnufvB761FX+TTCJTzZzgYmyCY4
         4fXJbKwuNTwnad+oDD3El0Aub6wyBi65iThgwcS4svgKQ89G35ENhuQ2UhiqIVjfYrEi
         qavTt9Oo6wX0RiUFLZ6BjFVTYNkO776oBWDr691xuZabWrxsgkVQUPVxZ66ErQqPTL98
         ENejnKbumZ2m4PNPPTOysaByX2uGPH2D7//iAn5Ndw+vxkq0uMXXyvleG1J4LUmiCkeV
         JpNQ==
X-Forwarded-Encrypted: i=1; AL+hErHKniarIQRhLWhufPE5iw76CgyfPu359+fNFrXkEFthyPVUyQbYyDYQafyQt4v/jWy4VKDLuryNGY8=@vger.kernel.org
X-Gm-Message-State: APuU4Z80VemuewMP1FA+XLBCyBKGHwPaU9yJS+tjDOAtQQeCpkcwq9vn
	kwTNDFfJQ0OaxyxScG4d3az1tWk12+VX8OwhM3MbOi/FJf0qLcaT9+S/
X-Gm-Gg: AZFdTZdzQ3O3fZAerC7JxDA3kS+1dwgy8pAVNIK2bUC/LHHd98HAclcxrNz2ckEhm5R
	rgUTRgkRSOTmNtRfcGyL8LVKGJR4UPCZgQ8kOZHWEczOiH/97RBOSfS3RpCOaeH9kXRSeYELwo/
	SCcj/qM+LMfdrI1K0V5VoN9vd+23s87MzJ97RFUuw+qY9Jg62Dkl9xEcNHRnNl3rmcsC5cY4Ebq
	XPGOXcQyUSF22QTNyHCZOPLLoWnqgnxPr4KXYIhTB75kBELXEGh8k+mx3IOlenDa9lHWNABkEJg
	GA+T+ldGet0/TTEJwJ8BsWEV/qP7HxRRSbMMJNqy/FI6Xh14zoYKiJnKTbxrPltPwotsJAH0zho
	XdKOiFI+epcGDFm/21fhIjZn74IqBsiVewdlChxD1je7wNMMuM3W/iuK88BGnGxsvDRwDUvzFJ4
	K+bqXF9AfbHcuNsm/70BepbSn0UNrJYNZpLoXd0KhbGz9a/fYmbpRikDe3rImd/2uJmlmGdiJNe
	wlF/8R4X0bxYba97YOFwGGRS8xEwmQskWijOWN5Qf5fHuP98xzMxlE7ewO4/UUF4AAli62H5N6X
	yysybSqsBFT5zSjVuNyUC0NGmMusZXYHvvyKPALr
X-Received: by 2002:a05:701a:cc41:20b0:1b5:ff72:bf58 with SMTP id a92af1059eb24-1b621bdb00bmr935102c88.28.1797069589482;
        Sat, 12 Dec 2026 01:59:49 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b62212396esm4619395c88.5.2026.12.12.01.59.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 01:59:49 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: Vineet Thakran <vineet789thakran@gmail.com>,
	gregkh@linuxfoundation.org,
	nkapron@google.com,
	ruslan.bilovol@gmail.com,
	pavel.hofman@ivitera.com,
	linux-usb@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 6/6] usb: gadget: f_uac1: fix feature unit and AC header descriptor leak
Date: Sat, 12 Dec 2026 09:59:18 +0000
Message-ID: <20261212095918.113346-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAGEkeHf4vACSvKFeMp5eS+Jj1hz_FxMfYqtvd94TcYQ=DphodA@mail.gmail.com>
References: <CAGEkeHf4vACSvKFeMp5eS+Jj1hz_FxMfYqtvd94TcYQ=DphodA@mail.gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, 11 Dec 2026 06:12:48 -0800, Hungyu Lin wrote:
> Does this part also fix:
>         https://syzkaller.appspot.com/bug?extid=debc5c305403f180c01c

Yes. That report is the f_audio_ss_desc entry pointing at the
file-scope ac_header_desc pointer instead of a descriptor, which this
patch removes.

#syz test is currently disabled, so I ran the syzbot C reproducer
locally on next-20261127 (arm64, QEMU, KASAN, usbip-vudc):

  - without the series: BUG: KASAN: global-out-of-bounds in
    usb_copy_descriptors, from f_audio_bind(), on ac_header_desc
  - with the series: no KASAN report after 60 seconds of the
    reproducer looping

Thanks,
Vineet
