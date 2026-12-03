Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796260331;
	b=GTvup08FKTpO17wgzZazklVG9EpZPpIsW9GwZThUSeH0NeTnJ5VHwYZOrpyM4jM8AFKO
	 TM0shIJOIlYvbj/lt2DJbgCZ4z48tN45bOkn0sRjspZ/iYYZE345kwtdgnmdNKyhkMeEf
	 gpDampe3p+aJpSFZedTuV19Lh9pegxCp8DRcTMT3JbhQokDwNpyFed4TBN9s1yR+NpMZS
	 lLErjbo0jIaDjwV1QOonBPSlGHYCvhhqAbjXVqy2TMkhvbLhhg+YikYXkEdNcGGn+j/W4
	 MJNr0hxs6Vay7HdsP7jhG/yCJCFtLHIOVbch1apLlpQvsx7mfDAGLg6jUdgQKt+7VHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796260331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Il79FhVud1YkTMIedF483X3vr6tUcvHlXNQp3a/mNlw=;
	b=cz7CvPe6/cGPykhIMSme2nneFIlKvIxX1+JM4GezdWqiGnRROksEa0tBv7H98JhxTuvf
	 fFyifln2G8uYMXviBQtB+AADRxbA3d498Y5ixB+Agp88U+KRF1eZwYwnleNtlo22Yx4fL
	 ZEDRL94t8Yb9NyrU5zPmvuAjxtcfqo/Iobh7MCHkv47AV1YQfhZ6P1zgTNEW5kK35P+jY
	 T9j9dj1EbkNfYbEZHem74kqdkg0X6lay+ouaGeurOtILm8JEhHtpIjlGJeMOE99DFQkSG
	 zv+3EFc7K1xMVCLf2YYyb0VnbAooOWJkf0awBa4LqFwGC+RErNvUHR9Y9AA/Ci29OxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cC8vPbJ7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4C3F606A32C
	for <linux-usb@vger.kernel.org>; Thu,  3 Dec 2026 01:12:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4C3F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cC8vPbJ7
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so7535306f8f.0
        for <linux-usb@vger.kernel.org>; Wed, 02 Dec 2026 17:12:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796260329; cv=none;
        d=google.com; s=arc-20260327;
        b=P5Kwqi1UUb9sgHddlLs3cj7IKXQdF7gUsUPkDk/100fFBU2Pd49o7nK+y5JUgxNTF1
         imN6/3w6fsqLILlaZsQ5n2HMNdRrqYqh9TqXu6WpnMOTvsoVklaOir259Z5nNckyp+ms
         kfMtXHCAq3jzx9u4RVjtZYSGI/5DGj7YPV6o4ayjCx0PGQDJ0jkv5aE0fTZBnQJS0wyv
         OF+gaRQIMqlcdiIxRK0ew31W3equfY87Y3L17DUHDuW2Z4an0jpysewpM98iD3sD/Lsl
         Zi9ZiHH+UzHHVXZOQ6q+UpR4Ux8jwl1NaVunnhqlFlLmS+RtZSmISoTJdUYS83KUfUtr
         utbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Il79FhVud1YkTMIedF483X3vr6tUcvHlXNQp3a/mNlw=;
        fh=/XafWwXInU6xSAMitUKTVJtcnn7zkW/jx5Qszu7SSug=;
        b=Q3iBJJTT4295+MESe796Nt0ey3JjvN9zj2D2kj0kxhn3sZZOwcEIKmk1FE2T8ZbM1e
         uTqe7IOI6Hj2zvgde03Z6lI3NKNKJlqqPzYxUVmVAOyE3q2KnP8NdU0/9f1qq4baf2rP
         bbtKJPMUAAs3XJMl8BM4OcONmH/zNDrsysZS1POR24E8eBP3W++QyFKm2d9p12j8DZSp
         Z3P1uuLurNnW3N0oxVS9iIEm7b3ETww0gmHsflor21a9ZNSXhBf0KL03zWttCUm+2F9f
         jaRmKxSb5Bb5SbXnn/WupVvCPyW7KUaPNSJfLAuU4ZfItk+1JYw+80hcSdCU9HLKIPR6
         A66A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796260329; x=1796865129; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Il79FhVud1YkTMIedF483X3vr6tUcvHlXNQp3a/mNlw=;
        b=cC8vPbJ7WcOeoi8c8GyxlUrIJyot5Pn3jj9kvmYA9A+72Rqp9MswsLIUU0bBxrZTKG
         atfFL1i8m+pKJG6vnyI/9ky6sMBxqjXYzx55PWzU40IhkWE0V/3uwL33hKNCugrH3G5t
         1EZuLFWbJYcD4/oT3z7bDzl7+70JljpBO4CTPNe4mRgL1n4zDZbQQsviTvHWVtTfpge+
         2firzLkTTpB2Sd6V+7wG3nNQFGYF7qqWYqNB7s8OEZJjlQmaR3QFePm7yibe1Djldt30
         o7TpfSVsxiX+cwptD1jn1kAY5ITzhgGfCexVSfhOPCjY6jM91UH7vVXf8luJjgQ/YM5D
         QBgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796260329; x=1796865129;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Il79FhVud1YkTMIedF483X3vr6tUcvHlXNQp3a/mNlw=;
        b=xUxh3hhBkccHzAqDTKZAvyeLrBzGZwAjzeSffbzwD2g+0/vXSpwatg90XgAatzwrGz
         h3mkulggzkK8Uy4bKY4emD+YnvYFJO20XpO1jHLiLe6lAeiVwZg/Eoh3jlYAd3Lf2a2/
         6j8b2vWxWxzshBHYDJlnxVW2f8yC/PfdfvABlRN+Yt2cLc0eFPDB9qtxAUTVozHDH1mK
         U175r9YNBFxUq1mTdr73Qw58dk+75LvbVBjIPThocpE0LRXkhs4GsPYL0eCEewAVOL9X
         rh6Z3JM8d4MMnPMZjzAPKKyInADbGyIoaMIWErIC27D/9LAXOBskI7x0INBlxhXtzVSz
         m9Eg==
X-Gm-Message-State: APuU4Z/mfv0Ezs4i2/wqCWJ3Zc5XPlJY1+IZ4kqBlwNpGdaXm9hzxY/l
	8M5Z4VID1/IfVKD8K6/brUaxcaMqO2SFbgcseXwwCKa0S6etEPnlwCdQA0nBnNPW15TBlBkr951
	abk4IvXVem4Fj8OxxjTBixCU79xiWh978BR4V6aYd
X-Gm-Gg: AZFdTZeSP9i5vUvHgT7uA4JUnT3CuTY22prO+3Zb5OW7xCHNS0pb6/CD5GGtNk4Wewf
	EmaZWXVjF2xemdh+U4KJQFxsyZS+5ODzPk+8ZG72Oud5xOXoa12KT2Zj8ZOCYR5kE9jgOWLzTQw
	anTiOv55eK38YgwS6UhJgl4juofS765c5KbTNJAS+YRgFHxzkq5N0jZywTKOX69M/lFJIVdIObE
	oq0N3aHfLJcGkhx35PWwdWXJ1jI7tmNAiOTQKboQey8CKj6PGbedhB6o+LEtNdihzDjChj38Da/
	Nsvj2MDVnlqDvEh6kazO7ByGkNq0v6lwk4GVMBu3TbIoFjUQerXni77Mm/FmAUK/5IfmCI1Fn8A
	fqywRuhl6W9IaO2kZ1/pmmtTHTjuv4H/jAU1F3O2kVGHE+UTdccEA2i/GZSCAeoqKTXycJvtUyh
	Vlix30hEbaX/Hl
X-Received: by 2002:a05:6000:4a03:b0:4ae:f6b2:9fa4 with SMTP id
 ffacd0b85a97d-4aef6b2a3b1mr69446461f8f.47.1796260328953; Wed, 02 Dec 2026
 17:12:08 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202220649.4142702-1-jthies@google.com> <sashiko-outbox-246687@kernel.org>
In-Reply-To: <sashiko-outbox-246687@kernel.org>
From: Jameson Thies <jthies@google.com>
Date: Wed, 2 Dec 2026 17:11:56 -0800
X-Gm-Features: Aa3M54qVnihwQExzzHZk3yyOXrJlravAgWvjNyPvGapH9XDt4ZG3domtY_Ymomk
Message-ID: <CAMFSARcBEKisH-HhHNuDNcuU_HEk5rxy0OANMye2jrQZ2suopw@mail.gmail.com>
Subject: Re: [PATCH v1] usb: typec: ucsi: Enable notifications before
 registering connectors
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> [Severity: Low]
> Should this bug fix include a Fixes: tag for the commit that introduced
> the ucsi_init() registration sequence:
>
>   Fixes: c1b0bc2dabfa ("usb: typec: Add support for UCSI interface")

I'll add a Fixes tag in v2.

> [Severity: Medium]
> Can ucsi_connector_change() observe ucsi->ntfy with
> UCSI_ENABLE_NTFY_CONNECTOR_CHANGE set while ucsi->connector is still
> NULL?

This is a good catch, I'll address this in v2.

- Jameson
