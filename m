Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.72
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796975191;
	b=baIsjVSpNYQjR9pX7Ohp3VXyIxu1MFJgJYQudRUALY8ybD4t32aH/izXySd3bG3huaId
	 +1V5y8t9O5azBpV4Q1rdd3DQCTJZ9S70LVZzY/YwoNiImUn7izk/P+XufrHboLSrSX3rW
	 xnLi8/CMkZBRUooGaAgkmNh802L8C3B8878rWKHDeu0P4D0V//LCdVGWv185j+9iUeN4M
	 QxA2MoPwR3EduGhA90sirj37Ls0Owp4j9OEd3fPwkWvODJtb0QHIYYyjaArWg6nHJgBzO
	 zsUZpThghGRf2aUrvf7BkFxioUDVfTMwD/qOUDqVnm9lzIlMPvxZZemSCp2fI+zmKpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975191;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=wSeAEk6tFGo6zt75TLxdGctzwjDY22rz+t6QaNXkREA=;
	b=afH2kXDxz0e7Pl3GTKYu5E7QAEGrhMwtt+rnsNyRplHksO2tFXWodTLrmZ2cnGmuEXDN
	 ZgI7VxAxANEDCSI3YEtJwOG0KXUXECZQ/3kwaNzyIoNBW/j0NK2mLxXh/TNrep/PSz4M7
	 2dBDeVjdlCBDIw2XbuByKPDYCqQakNdl2ZybbwttrbvcB9xWY53esN2npDHEHOAqnADx1
	 jObd7GfGCicmtwviKa/oDsLxUmnhTZJkRYf/GOE8QGQGWv+l4GaOKSbZUNuee0PPpXpsV
	 U+0JHGTDaryVKIFrdRPNowzC0iJGuMKAhJBqKSD7/OF5ILX53pBeAEyP/vCPfJHvfiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IyllQYKF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.72
Received: from mail-oa2-f8.google.com (mail-oa2-f8.google.com [74.125.231.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DA2F606A336
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 07:46:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DA2F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IyllQYKF
Received: by mail-oa2-f8.google.com with SMTP id 586e51a60fabf-48f1c6a7779so376379fac.0
        for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 23:46:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796975190; cv=none;
        d=google.com; s=arc-20260327;
        b=KXZT8PkiBcPE1MGHRqUoZ4X+JsrmgqSM7dWyHkzux5qmTo4/KEPVQZVqu2uVQKA/iD
         2wPsiwW2El+UxFs4KnhgUD+oLvCVaA/Ob4BQcd7pKFBtR0atNvhsT3PeotTA1K5vG+Si
         caGDhnRVFBCcPxW8eo94pNTX1OzSPyseIh7nwC9ct0B7/tKvcQ8SUHTh3qD/wGD8imth
         zxiNebB67wedhzH+BfKEUbRMLqpSn1+ty0cEHKb8uAAyz4G32yEBh4omW1d8pJ0nuNiX
         8RfRTQEPZ0R0igXy2yP/UyHeWO4MKpwBoGSEngIL0z4JbyzVq5MJUZ3RieGD/SQUlRoT
         gitg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=wSeAEk6tFGo6zt75TLxdGctzwjDY22rz+t6QaNXkREA=;
        fh=6aonN2bJz6g61vAE3zTq5NfBM5+xOzVnQlFCHapTIcw=;
        b=lCJfsNcuTAsftBqSHPbvLPtuQrZxBRH+UC5sMAJw8CT+PW6hvH4BTUY9Qn+kWZXn44
         hlsBurIgh7LE1Y72gqicxMiVFCt+TXVbNX4cWf/v9FUAXnoNu06/6EqkTcHcbPmiMDKK
         jDCxTQntU2CGGq7m3oKfQLms4eL3XEJsuGW8DymCgFe1pCNAE2R2GyXdDxIAJ5UJcaDZ
         UMihpD+kiRy4CjnMn8J/qVjL9SooFVpeWBV0r/LhWADnv/8yjmIJ5AaNdr6OU/hI6TyP
         enkjOyKd7PZPoID2E4YIOdgRbnH1w6UZu+AdXW7PZ9qnkQDP9zIP+ZOiv+j5MsdLLOGR
         F4KA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796975190; x=1797579990; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wSeAEk6tFGo6zt75TLxdGctzwjDY22rz+t6QaNXkREA=;
        b=IyllQYKFMy43a+GqFrLhwhf+RO/c9P64Q0AcreLeCUzE9K4rxfWa3TfzYWj0/gKNJM
         sgCIEyvBfZ6fiY55dGMMosZ0AhqFZjdWNmJaTiv6sRCRruKBK8JipRXnpB/I86A5NX8r
         YGzPhRNOJSbD4OwHLPpi0FRcmAMZuGEV8PKSnL6yh6ZLABRj5qMH1S08d7T8h2zNS7Xd
         dDS28SSA5yEadbiequuwR4tdpeaI4NleWHWK4pPyNuaSoqlZUrfeRrv0+IvgBE2PlsrN
         vi6zQM/PvgNuj35CCRfRtTvwOVFKO63lzs9FBjh2N/NIzDTrfntLnz62VOsmZA0vF9rT
         o1Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975190; x=1797579990;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wSeAEk6tFGo6zt75TLxdGctzwjDY22rz+t6QaNXkREA=;
        b=mL1k4EsnYMQ50L09gwnBPCVwYCrGybe+VdQxvvmcF7hX4dtPgFH/gYH8IsumdQ7FUX
         WYe9zk5gXbO+26Hl5YXmFXnsm6hPYd61ldSu5c+b5de3D/14mPhAekKccyfSTeaX773a
         Zbm9n90lTOWr3KCbPFY2p6LtCEsl95PDTBuDLePGKip8M+8dwdALUgIwwogDZlAs9Ov7
         +u24drdOlT9jF0QOCSyIClm7aNpbWGKmKeCIoFVjHP3Vh0Sk3xVGQ0YnqALCLDpfBcCM
         6SUWVnwWPjc8WUgU5aTU//N9k5k6wp7rHpSdUQwhGiAjtnisfvDh/+peqoC7F7/7YLv+
         QCrA==
X-Gm-Message-State: APuU4Z+yZmS1GlNHWpmJgHSKDo+bNF4CYpQAcE1DWzrRrI1dHiL9E6fJ
	gY7HVMEuQZrS3K/NXet7uJtSM2olCrsm5nF2VWZOfJN4qCQsTGV791RgT4Fi5vuwWOyQAnLRzjX
	WN0Xq0blbL9UNijZgtnQ1qqZJVLXDXLU=
X-Gm-Gg: AZFdTZdkrydgI4Z7FCCl3IRRVsGPwrBmc9PhROXcANtKw7TI2i9pUTYhwKDgnuNunFb
	eYdjd1cbEdZb7jrMp8VbhPepTGfZGjsLwuTBE2xyv7kq+wajZOghijZuuLT5IZnj6FtJxpp/eh2
	5oxBX3gmfA0H7wFnyx3TNhUIV/hAScVhcpN8Ot5PQDpE2dGEKbQ+s4Qxn+NpzwL8e+qyDIbu/GL
	zvNtNxKqp8WAyxD9ibUNbGK+x3RFO4Q6N2VI/NZteay60O/ToPNKZ/l7qtSVbvxl8F+FgUA72Xe
	YO+QwI7zZEcrGpU3rvgCClUMeMXTKOgmHxhu6JQbCfooYzBkuDWw/jIDD6JggL8biQtaMrdcflo
	40+zIPzr78LHTsREIASHPFqOkqcW5gmy995Km72QeJ/+q1uQnMHdwS0Ws/vKpasN13ZLg2UCdGY
	e3r76Ehcr+D3c23dFmdHMz937QooWKw84H9BagIN3kBNuobr3uc34Z
X-Received: by 2002:a05:6820:162a:b0:71b:e442:ad56 with SMTP id
 006d021491bc7-71c4cf4fa18mr1331655eaf.55.1796975190421; Thu, 10 Dec 2026
 23:46:30 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Thu, 10 Dec 2026 23:46:19 -0800
X-Gm-Features: Aa3M54rCcL2OsCbleTPJWjVZHAkOBzKsUTJqr_ImsoNduHrYyH3G9XkTFUKgTKg
Message-ID: <CAGEkeHdCjUngk8mc9uTkux4y=xWVs-hM2c936M-Qo94kX7kBPw@mail.gmail.com>
Subject: Re: [PATCH 2/2] usb: gadget: configfs: fix ext_prop race with composite_setup()
To: dreams200260@gmail.com, gregkh@linuxfoundation.org, nkapron@google.com
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, 29 Nov 2026 22:25:08 +0900, Jaegyun Lee <dreams200260@gmail.com> wrote:
> composite_setup() answers the Microsoft OS 1.0 Extended Properties
> vendor request (bRequest = os_desc b_vendor_code, wIndex 5) by walking
> desc->ext_prop and copying each ext_prop->name/data into the ep0
> buffer (fill_ext_prop()). It runs from the UDC's interrupt/softirq
> path with only gi->spinlock held (configfs_composite_setup()).
>
> [...]

Reviewed-by: Hungyu Lin <dennylin0707@gmail.com>
