Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797904460;
	b=Z954klOEJhrOoycpv0gcKpBG9oOv5zPQUzG9fUaHvlgmqmpCVet8C07e34EBoUU8bzKS
	 2L08tt8twyfD5lCSGXfwMzP2+Iz4ccp9iHFa5mBuBM99E87muj8Ir7bXbDtYxJ4SFFRDT
	 MaJxMOtqcV84Gp0ZWlOtE4XgtuGW8B6YD3szEeYQTQ4WBJmb+VEln/hPNf1UPpjnb6B2V
	 abtyyaaR8CYS9lrnRS+6r0Zg1aApiAgh7wuht697I2D68nK/G5SUofQRmu53+GcVuRWLE
	 MFQcBlRCi7JCWpoFoXcf+1owL2J2ZZjxB/hhQ4CEkq2NL4G5NUVhaJwnUaovvX3P40A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=mdDfLopVYPYAtN42f6Ei4ITuPWhkmOecE7VES9qogKY=;
	b=EnCKX7Cc4Cbb6ZXdogGRnucnuTJImD1DM31aoeZUdCK6lK81I/jxnRekZqsPv5USJDTi
	 xURR1gCiYFWIq0/yjutKnVeHwxgA4bKZ2N6/ITZpb+MoxAMKnJB+TrGa/IjpywXwjrptH
	 DD9JuYkGTBUDyT3cZhNS4H5GjXQpVBtY9ML/snnWaMvopHfYyXty2oO558+rzCspO1hMb
	 VhAWSQRWnyEjHrsWbnkrJOmnKHldPhIrRvQ2V/R9X+D1WItTbaYMIUznIjNCNGtMtT3Hq
	 dndzXKYQzaEcVLix+ByCxs6/XYsfgE1PhmPa5/I4bKWuwAQOyXXBWJpxhgt5TXNNQiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jilxq7pO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.181
Received: from mail-vk1-f181.google.com (mail-vk1-f181.google.com [209.85.221.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E9B3606A6AA
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 01:54:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E9B3606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jilxq7pO
Received: by mail-vk1-f181.google.com with SMTP id 71dfb90a1353d-5f1d78726f5so207374e0c.3
        for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 17:54:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797904459; cv=none;
        d=google.com; s=arc-20260327;
        b=RqbymlO1Y7FQAaZsNsc2smxZlcMoSTacBV5etKQbQeMQ11SscWAcmCvMnNtYoIA2Ps
         f8Rwjm/7InRXLMUcDB6q6DskjfQnox0wm5XXDgJ2/aWkKghUc9rARdk/pbt4RSq6Ec+d
         NpO5+CE2AilqdIgvuE3FR2FZ/mYQXuqtp5iPSOrn6a0S/h5OiNGJn99Ra9mAmnG2yN0/
         jzzn/EdCoCxRvPFNkC8kbhad7HnhxxoiYqcg9Oy4T+iA0VujCH6qOkrncnka3mqJRbAd
         b0adaCYVJpa15Do8Pc4cktXvPf144M44rtQv1TTGgtHZXXY0lqa3KP6CXfYjAowhOT9K
         VulA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=mdDfLopVYPYAtN42f6Ei4ITuPWhkmOecE7VES9qogKY=;
        fh=W/LD66cvUQtczv5s3uV7CXrTTTnG7/z1rnGueNSRCu0=;
        b=qoR5jOJvMWggEv8GRp1H41xTL1LaI+xX1S1gmxl2a8pJRLFPdUX1jAs/F8boM7xKKy
         pXKme3fGYBG/yBUsddHIeVzOxu5kgKOC9Fmh7QH2TmM9BYZe8aexiUKXRYIYlcaCM1zo
         CpQ8VKAByXXdbuCC5D4jt2X8x63uLSGDoYP3B10FwQZQs9MlkZJpuCaLcGg9l/w0Kk2N
         SpH8Ts0vrQE/Q+cU0qQZxOzHQ9UTA8xNngfSh1xH2k46zR5RiDb/YboORMaPYUU5xpmp
         8d63rkHlFLctxv4U6osRw/1VFprzsH2j7CaKReqkKNKJ8uMPZEOZ0CwJHNT0ZMxblR9e
         Vuog==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797904459; x=1798509259; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mdDfLopVYPYAtN42f6Ei4ITuPWhkmOecE7VES9qogKY=;
        b=jilxq7pOv5z55XbKxv/M2JxM+/99mxIWN4vYyOx8d8sj7LPt06v9NN7OytVaCWq6Zb
         7pb6OHamF7d/bNphJikgs2+g818CZdN9gaVQeXD7hi98a3EXvZ6AKpqNDD7/P6pfIyvq
         goaj31jIY5YaUHJYwT37Otn3kEiA2Hd5pvIpCeMA5PcZjbyFVs1VqWUXzr7cmiQ91GpZ
         rjjUEYl+UaRfjSUTJVw3BUAtTl4igvLNmSg7WOG7Fp0wMIf9hdhzxsLt948pBvDbqNvM
         jkzkcbKsQiqChrcJjJjQjkH+e0MD2iL54BQPPNue9mdtFDRUarvIXYBHGCPFEDXwhrhf
         6lNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797904459; x=1798509259;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mdDfLopVYPYAtN42f6Ei4ITuPWhkmOecE7VES9qogKY=;
        b=oRzuV2MFugbq3ZcAdrmWvOyu88A5uqI93YjEuoZK0GGqfjqXOFNlSKETH9LDEL3OSQ
         9W0iZa4FGXx1Euz6zrxE25TTP65ZJkD+e6eoBaHUOV8KluY7f+k6iEmstRJOYktUeHSZ
         q+kxep4JfqJWl2zmzKn0CLxPTYBqonOzjbHSV67qWbNZ2wLH3+WBJp7E2CX2JC5Cc1r4
         Cza5/oTuhiYaZCEM6ktVhhts+mk8dJ7FLTszb/mutloVSAXk1Ia28QAXY7/gZF92taEK
         JCUjZ5uWd2iYFkvFrzohvh6Hm+PobsuKkqzwsj0AfiC7Eu1IkcjZuA3IcM7Hl+iJpGHG
         1xpw==
X-Forwarded-Encrypted: i=1; AL+hErE64ozZbWi6jqYVeQ0XupZmBrW2QMPnsc3YoTRKad1kX0wBahRzj9k5xhSwlNhPb+I0Co9OTPtKMWM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHN57rNn++6MzoxINaXWupVOjMh568QxziTe/REyE3Ji5WxC3KM
	b7e/qv3tOSo6XH4oVQxAiLHybJP4/6n5JTEga41NX5VbAQLZ9m59zGuO6RD84h4BS0CkkRnkeeE
	kw629iEzWciwgmBUpizdCUUsWEPemnFI=
X-Gm-Gg: AZFdTZeZAdyGRGamsG+z/XcdVKBmkyzpkaWizs2A+a236NJ8upNyLH0ePlCxQRg5Ur/
	N7brgJrOuGwEgnFxX5m/Dsyo1wCMswwplt73N6LkHWSW+pNpD+gJJixsLxdhOwYK/OnUwmbNV+9
	6aukYGASZ9u4/O84h/y/3MKCWYzB46FGkmK7Ht9FdwhvaFNi92qpCcDE0ArS1FU0LQKGvy6Ff0V
	g8y88+kPn2zyWHLg/HTZxI11o6odDfXHOeaFqgl+mAlK5k36f9i81/177kCTPmbiHAWtFssTCgj
	vcPh+dWX+hL6NsZv7LJ11NkgGtOToEW9YzZHFUl1+FtD/PVO8p10DiKeG0uOEA98qY6/7RRSoXP
	eGRSd2CaoDl7DybTGxrz34sPVyOyGfptB+gBt9zEQvyZrM4g6wJ+/O3AVBAAYvZ22RO6j3hxEtO
	FmwllaiomS1no8IJwnFJ+RLfJc0ohBNIsW
X-Received: by 2002:a05:6122:3d13:b0:5f0:340b:a282 with SMTP id
 71dfb90a1353d-5f1f4bd94fcmr148950e0c.19.1797904459054; Mon, 21 Dec 2026
 17:54:19 -0800 (PST)
Received: from 511566560828 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 21 Dec 2026 17:54:18 -0800
From: kakitolozano@gmail.com
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 17:54:18 -0800
X-Gm-Features: Aa3M54pchtc_3ftzDcZpsXhy0y-Kpd1UhMSVTyxijnQrlkzCm_CYPjQ6bXOuMSk
Message-ID: <CANMzWKv-Ub76vy+xA7Ygi1rVK9_jmTWSOPNk_MocvCEpKZr6iw@mail.gmail.com>
Subject: [BUG] usb: typec: ucsi_acpi: Acer Swift SFG16-A71T reports one of two ports
To: heikki.krogerus@linux.intel.com
Cc: mezigore@gmail.com, gregkh@linuxfoundation.org, linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Heikki and David,

Could the connector count fix for the Predator Atlas 8 also cover the
Acer Swift SFG16-A71T with a separate DMI match? Here is the
proposal for the Atlas 8.

https://lore.kernel.org/linux-usb/20261219174009.240284-1-mezigore@gmail.com/

  sys_vendor     Acer
  product_name   Swift SFG16-A71T
  board_name     Arteon_GG
  bios_version   V1.07

ACPI exposes CR01 and CR02 under UBTC. On 7.3.10-4-omarchy only CR01
gets a Type-C port (port0). GET_CAPABILITY reported one connector on
three reads. Both connectors answered the individual UCSI queries.

  GET_CAPABILITY               0x01300300012000020000b40100000144
  GET_CONNECTOR_CAPABILITY(1)  0x03e7
  GET_CONNECTOR_CAPABILITY(2)  0x03e7
  GET_CONNECTOR_STATUS(1)      0x00000000000000010000000000000000
  GET_CONNECTOR_STATUS(2)      0x00000000000000015387d1f4222b0000

Connector 2 reported a USB PD contract as a sink. The kernel logged
"ucsi_acpi USBC000:00: bogus connector number in CCI: 2". A local
workaround reads GET_CONNECTOR_STATUS(2) when the messages repeat.
It stops the flood but leaves only port0 registered.

These readings are from the distribution driver. I have not run a
patched driver on this Swift. What further evidence would you need
for a follow-up DMI entry?

Thanks!

I used OpenAI Codex to collect the readings and draft this report.
