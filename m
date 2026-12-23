Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026701;
	b=O/b4dDOyHyZeXXVFy69FU55bKrYcQzfZPDSnfNfbaZWOQkAHijZfIedc2c1ICsU9xJQF
	 i3t3RU/ATWpqGZWgmlgZxS96waQTPyFIs3bOEc219p3zHGtzZfpARmJVG185FyIEdGv66
	 Otw3f3vkQxoisO5G4smzm1AUHG0A/2PlWOJsPvwpcZnxkabUr0lcYUgW4cJoDq9ytm2Rj
	 yKpt52K502/Jehj4PmYWdV/AFMbyoFlXUMsZO/jk53zztAO8oPLecrkv2SQ2KglBeYtV3
	 JIG5sH2tmQUZ6MtG0pDgE/ReAq2ttpCImcYXL/ziprR+t224oIxBpX3D949mAKn5CNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bhatF55YDQXxR/MQGwnRma191xBnhAABDwAomSvp3AY=;
	b=3fZ/w8UeL4HWe7miR2qFQdDlX9trQ+TjoWlmJMbdT3BhJc1N3VqMh+1OqCgfYCGVdgkh
	 oUWlksDPoH00ySTexUCuOxo3hShvApBiSo0AnrppOXrXcP0ZvKT/OPTLTRJ85kPtOVvtO
	 gUieqfV/yCaNcXi5QeA09nLSKczOiv+hwI1Hltzb+naa15QYQ8QO6RG+BsiIpwtxo2Rj2
	 fDCM7P6QDxLHOvoIyYnHOWt5kEc+lQPfk0bFCI+ZlxFKssnR6CC52EGweqRLBxJ3SsK5N
	 fb53RYCRpom1ZZthpK04SoYipCjPyGQ3EIbSkWXE9ZHCr8NUKC/UZfmuZUnp0ZpU13w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eEWREdEm;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73A0B606A31F
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 11:51:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73A0B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eEWREdEm
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso942471f8f.1
        for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 03:51:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798026700; x=1798631500; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bhatF55YDQXxR/MQGwnRma191xBnhAABDwAomSvp3AY=;
        b=eEWREdEmxU3lF2StOefeI5jjKVMrz6E4W4X61FGvcVK8duFegsoyv0M8M7zMrV23Dt
         PsfCwlE7LjAHCkYhHL4c8wURbZEd2qBIg7ktDUmkvaiAm40n2qQjXLeZkVXXPN+2XtA4
         C9Rniy2wewSzCbTv3jByT4NMXhTK4d5hHkS+d2K0aObFkqGc/4GQaZo/JQPC6PlxA2vK
         7WeQuSYxdxBxGg+4Eh9HSKHAUkY21IlZHBi/aoq4MKIWIQk2qVCBSflUmIQ4y6Ow1Th8
         SXKhNH3/F0st3VaLCo/yc0+Rs7JoL4VNqHhQ2kmSkc/DF7mxiFNc6SjDZtOjOy3I2Aus
         6DoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798026700; x=1798631500;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bhatF55YDQXxR/MQGwnRma191xBnhAABDwAomSvp3AY=;
        b=eylX6afaDww94yGpGsZnrX1sF03j5up1l/j+oYFWfopCn9TM3TRBwyfL39KJqmCQZT
         WJv3Y7PaZ9n+YVGOp8WVet3MjcF0MEo870CLmq8gY8qrxaBrUOv1vn8LKWv7jVaHVkyQ
         3y8YHzS1nONvdEohPUPqLuWx4HmB/eC3nrBqxt4TVKsZcLNA/ALdn5TV1WR1c7qgoWTO
         SgNt8zGk48Dw/TlcGomvAq4QP7Z4n95pbOTtadPYOndcynLqVVtnriMiAqAxaEorSuOf
         aONT1k+ttv8nVwuX8rHjLecACueryHtWKWWzRvPtVfbPkisJNjqAP/BFT3gyZfE9ALCW
         tpzg==
X-Forwarded-Encrypted: i=1; AL+hErH69NvhBxqAB9YobAo58tsGFZj/Bai2otTMq5WKJd2kyEoMYST9MOjiI7vltV1XIQ2Ylg+9S54hu0M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzOF3HoibImBWWohsLlFExJ4fLnurZ8p9oSemuGnsq7f7ogWoJ
	SWSY+DL40rxWzrPpL9ZOccbVW+RB2/rMCT3967M4imOTEET+Na8JfRwG
X-Gm-Gg: AZFdTZf+5C2nN31DtgajpNaczJ+yT5c0icXgOfLS6HMQbwn+cK28IC7h8OtuURG8v/H
	KOG2GQl+NMiOxcq+z1SGeDmnSOLn7h4CEqxhBtSd56GAV5KcGNWwK9spoN0t2sDCg+Lh1BTlWxL
	g4nDbrFCOu2CFeI8ryJss4xPq+6ci1K11vtHZxuxSMWf60eP//5AIDucr01kjK69xDcnfmqcs7b
	0885BzudzHWU0DIQQ2sX8+cDYVQ9lKRatNKWxVd/9RjHnc1Hhdx08xRt9Q8uQuxgzUs9uYJRJ2P
	6kK5Qj7Fxsnk6X36YNXP5t8eBUZupxRjxxFcb+njNvzBy/UMpRAErbNlyJBjsA4O8dN+n1DfHuK
	Ks4DDLuNflcaeIrR2GlaHAOlPqmzlH03GW2TItfVrmB1LbC9a7mZ2NR4Mc97V6RzyEkY4FteB/E
	DoO2t8HBIffX/jkl+4GprQ00KwOsKQl462KZMQeqXbtxAu4UQBGDNcTmqmrRtr3AyqRGi2ajd0M
	qCCFHbg+OJfbgU18i3EEkFUI5T5lqOW9ShAFTCZDXy2oqPNg88jbuS+fJv+PbUUYO1sYro6/WYt
	i8cxf5eMFZDf/fEd+9ueQt8oPvzm2IeEeFKAB5OdURJmSv0coxGya5KxjnngwcC4H/twbYwY5NU
	lNNttFfnBiIbZGh97D5dwSKHAu1UWDdmQEKbHoGBX
X-Received: by 2002:a05:6000:2381:b0:4a2:ee0f:4fa3 with SMTP id ffacd0b85a97d-4effb7a5b37mr10104955f8f.8.1798026699796;
        Wed, 23 Dec 2026 03:51:39 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm32674681f8f.53.2026.12.23.03.51.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:51:39 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Mingxuan Guo <gmx472@qq.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v3 0/7] soc: qcom: pmic_glink: Deliver notifications from a freezable workqueue
Date: Wed, 23 Dec 2026 13:51:29 +0200
Message-ID: <20261223115129.12233-1-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <tencent_B9D55405BBBDAB9DDC1B3D15FDCC20881C07@qq.com>
References: <20261211161608.1773-1-tvlad744@gmail.com> <tencent_B9D55405BBBDAB9DDC1B3D15FDCC20881C07@qq.com>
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

Hi Mingxuan,

> You mentioned that client work queued just before suspend can still
> run during device suspend. Would you consider a separate UCSI change
> to put both the connector work and the delayed partner checks on
> freezable workqueues?

Yes, thanks for the report and the suggestion. I sent two patches for
that [1], on top of v4 of this series [2].

The first one is needed because ucsi_unregister_port() queues the
canceled partner tasks again and waits for them in destroy_workqueue(),
which hangs while the workqueue is frozen.

On SM8750 the work that is queued right before suspend now runs after
resume, and unplugging and plugging in the cable during suspend gave the
right partner state (2x each). I have no FSA4480 and only s2idle here, so
I could not reproduce your I2C warning. Could you try both series on
SM8475?

I also saw your RFC about the partner that is missing after resume. I
did not hit that in these runs. Do you still see it with these patches?

If you would rather send your own version of the UCSI change, that is
fine with me too.

[1] https://lore.kernel.org/all/cover.1798025836.git.tvlad744@gmail.com/
[2] https://lore.kernel.org/all/cover.1798025833.git.tvlad744@gmail.com/

Thanks,
Vladyslav
