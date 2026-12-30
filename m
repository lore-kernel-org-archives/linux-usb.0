Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798620482;
	b=DpyHEIhQwPj4IjmmfoAuJQImNrvvPDKfuceIwU982z2intcyL23CEcVpH65LZtjvdWjU
	 jm9RDIV0qieyX3s9P3knhVzDk+D38982EPxd6ZOL8trZhGRPWNUheFPH/VhjGI98xjy0t
	 eJxKy7yfFF2lR1NFlNfROSjDk933EaqFYEyobvZkitBPN7DxHRL2lI+uWcpMGYaWNn1nM
	 nZaef6QYvDnjFama4HMwtdXZDLZLCBzNblDX/lK0/zlgiCD9f46LjJSngq1aHQ81NHXNw
	 YJhbtIjvYLfAZ7LQW6IwumWiwRWsjOwFYjDU8TeY4r9FRw19cWZtzP/XCBfpXmT9Rlw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=swKjlT8jhiF80G0BEwVRc2ZcrPBc/5o3pW9hgfVAv0w=;
	b=R6IotvcJt0aPGUs5z30A0116SHJVeHXaqNNUwb4pfRbvaQl5NpHdwloQK1yM6YezOz23
	 jw5Te3H6hJ8KyPJZJuhLL7YC3awpQvfrYxLGQnBSo9pBF7CzBWgcZyZfJ9OPB8++9Bsww
	 Eca62vywX6Rt+H8fGcrjm8qo7a3LdRD0cFXDdmzVkjzzAGxvgmlGmtTqoSBARgEBLcuv1
	 UgZiHeSYPi6LZB40pQS4jbV/bTL1aJnlaf8ncW24UIL74VMqihmVNWfUiTtLGmplBRCU7
	 2cZMn0y2viHwteM59QNAiTG4rKznqfFIVaocOvQQgU5QwG1jUsH0xLIdnGRN/SY5/PQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=antmicro.com;
	spf=pass smtp.mailfrom=antmicro.com;
	dkim=pass header.d=antmicro.com header.i=@antmicro.com header.a=rsa-sha256 header.s=google header.b="NU6omn/8";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08EB4606A335
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 08:48:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08EB4606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=antmicro.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=antmicro.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=antmicro.com header.i=@antmicro.com header.a=rsa-sha256 header.s=google header.b=NU6omn/8
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-9264e17585dso62327676d6.2
        for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 00:48:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798620481; cv=none;
        d=google.com; s=arc-20260327;
        b=p+KLCJXGEk8YbmT/AYYyGAqeg7YUXOBmhV/9bZ3z/KH3DnVObjgxtlVLElLdDWn3Tc
         kBoiAR/TuyrILah/sFgDADSSJNmNE09IynAbpM3Z7aasLpKwrWH6Rn/I4oBby+5qCDRY
         WZPAvZ3rte5XM5GdmmcmI5iDFAvcWzQSrV7sHeK+g34W8RDoqN9Xmz66HO9qAqVW0twA
         MxVbPBHDujyl/OXkiU8e/MgyFgCaHpx/m3qQns1RFQR87CtHc3aVbmDWSgRqOsDdVW5C
         85XeIwa0z3dW595Ev9iC87N5pqqZcqnY9HnuY53IXTJvJ+d81NVDRjPOne32lWg/JE1W
         wWcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=swKjlT8jhiF80G0BEwVRc2ZcrPBc/5o3pW9hgfVAv0w=;
        fh=iMGBnfTmJfP1WJUX9lDMKBjtSBdifnlspyVYeRBtWPY=;
        b=blDN7GmAMhKw2TmyjvVkE/DeDRlhZJ9ek4oNyCOI66iGly/OGdM/O/IIpn9sDTr7aR
         8ssy0koFK0hvHy6H8b0hS3QFSZz1UROoTh6+ZjdF/VyU41WaMotxtxxBH+huHr5VERat
         rHDyXm5CfHKRZSvCGSuwK+9QYtrC/hsIx4FqXqw5NNaXrQpei44spi0Xd0mh19KTsMMl
         ixb6PgSRfJp62WcJ+T2e839uO821CmusDpF7tmienD/rZHvkeA6qdzP9cVM9Gpb8ZVx+
         SQMpCbBOPxDMr60EBPp2XZucq0roBSMSqiS0VEATdN+6Vams5OJeHX+yK/IS19pcumwd
         FAEQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=antmicro.com; s=google; t=1798620481; x=1799225281; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=swKjlT8jhiF80G0BEwVRc2ZcrPBc/5o3pW9hgfVAv0w=;
        b=NU6omn/8Tloknb7YcDnwDpl+fz1ZE8UShny86r2A82M01vWZA3POjSSjLrhECR8Ijp
         34kaox/iX6J0VS2cFytJvNEy1NAdkAUZ/DV9M6OPsU+brlBVErW1uPH/aElZIFvJYEBU
         GbpXNptQurjR5PBKL6rLPONuApUmh1ULG0QEg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798620481; x=1799225281;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=swKjlT8jhiF80G0BEwVRc2ZcrPBc/5o3pW9hgfVAv0w=;
        b=GUbEvml7Em42QvLIZpYRJkUypCAdt6NTpj5DHpCBhAMDSugpmnNWu+k0gyvptkhUua
         uecQn5c07axl97gpgXpFAQrzz4BgySpLW9kcpKvR2Mf5AeSqKG2MxYt0pxoORu3QfUdL
         /hkdyeSjMgpa1gH033lEhB93UhQ3vU42vujXeZzBF+7qbiKSCeat2acmFP4q/Vmmofo/
         6+v5OLDzGnyZZYFgzIdZUoQOA8duPwkJ5uHSiZcaAl+qgd11bjig/W6hWYuI5Kidhi+t
         iHXyIOiZtNH8ijS7Lt9oRGz98E/BEjx9hj0Fb8yLbeQ0+6yUPLrH+3xq54ucFwhW2Is8
         IogQ==
X-Forwarded-Encrypted: i=1; AL+hErFP5tL+dhd55m3EoTAwM1OCJ89Odmsy0QFjL6Go6JO2sG2l24EYJRLjWdscfRCY2wi2atHBi6vIlws=@vger.kernel.org
X-Gm-Message-State: AB4q+uHl94CB0awctqdadLGxPPj9dgkKJv2FxeNzVwOfBMZtCBau9tLV
	N45RI7GEydanGe9tik+k9GGNtCUQQQSPfFDQHg8S4OWAhLn1t2GJ8J507NBpu0LQMhb6QZh4lwW
	oklrOowfw0BsiWiDhty2eufJiepWmP7h02YrbTr9Xo/Vkl6Pcz04bvB4=
X-Gm-Gg: AZFdTZeD7+mhVsMH3mCPAk3U+tuGlVlmZYd0uED+DAwMdtltzaADPmgGtvRAmbeg52A
	HkqNKIXJNE8JsUa+bryoH9wOmr+cYi8FvAGem9BWAiC98mGtKFYSWg7ZS0pCS+BoDn4a5Cr1v5u
	0j3WjvI9SKrJpXgrUdOhErN7NnyKTVnMAZGhjK69RMpHBIW2vMaL14J8843uARyIQv6DQ+kWEe3
	0xnmkiNVnn2YscZq9Zie1a+K8qmfj9tw+5/NUoheF5tpZOWBM363PZrMScx7vZeoE/G5DH81wMA
	mFszr4BDZltaf7JQbwYj5s0w3XzYNTKxIKTC88ARjgr5D9CVjRSH8EvBw8Gf7NX0kwnSaqvqAAP
	HR6lgBYv+ybGx7PXW3enzk5k0im8JBQ/i3wEbYbYmYuA418xiJ6iGHl9iEgrMfAoWSy6j31zJY8
	ObCs3BFX45gLV3
X-Received: by 2002:a05:6214:2127:b0:926:60e8:fc9 with SMTP id
 6a1803df08f44-92660e81030mr311370096d6.33.1798620481013; Wed, 30 Dec 2026
 00:48:01 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119-usbip-fix-v1-1-e6c04690115d@antmicro.com> <0f144e5d-db49-4251-a18d-3819fb30ebed@linuxfoundation.org>
In-Reply-To: <0f144e5d-db49-4251-a18d-3819fb30ebed@linuxfoundation.org>
From: Jakub Jatczak <jjatczak@antmicro.com>
Date: Wed, 30 Dec 2026 09:47:50 +0100
X-Gm-Features: Aa3M54qOiGB6n8GkwxDP3M38ObqOwSTcPEhE9YyN1FZhsEN-MoWSSK9vIy4wGOY
Message-ID: <CAMESQHXvAt0S6CjD09XSgUxcDQpYmhoioOBPAJFRfA7wm3-g9g@mail.gmail.com>
Subject: Re: [PATCH] usbip: Don't print port status error for full-speed devices
To: Shuah Khan <skhan@linuxfoundation.org>
Cc: Valentina Manea <valentina.manea.m@gmail.com>, Shuah Khan <shuah@kernel.org>, 
	Hongren Zheng <i@zenithal.me>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org, 
	Zee Yudenko <zyudenko@internships.antmicro.com>
Content-Type: text/plain; charset="UTF-8"

On Fri, 20 Nov 2026 at 21:29, Shuah Khan <skhan@linuxfoundation.org> wrote:
>
> The change you are making doesn't match the change log.

Updated the change log in v2

> Why not remove the dev_err() under the default case?

Since the speed value we're switching on is user-controllable (it's
read from sscanf from a sysfs write), we still want to print an error
if an unrecognised value is passed

Thanks for the feedback,
Jakub Jatczak
