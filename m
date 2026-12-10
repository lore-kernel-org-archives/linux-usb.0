Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917618;
	b=BgIULmV+cNaS+oHVSqCYkvfxFKpwuNe1YbDAKWIiKZ8FgxiWOtsjT4zZg5qq5wsPKcYV
	 ja+sC/y8miyjWW+wnaXqBpdFntFc83OFQqsW03y5PUosT7bYCr6oPu0Z0qmBtR0CiyXyI
	 gEdcPuNSj3JhqXYuYbNr7t4Em3jOu0+3ncFy3Uo7t406skx1gmHdVDXCBbTmhmnS/cWRZ
	 U1FSafn6q64A7Wo7ogI1zkhF1P/Rgqky6XaLJmpbciOOLWUu+gQ679qZELVJ7quL776eb
	 +uTiZvmERoV7Uh/RrlWaSLl2OxUPKhlHGPaJnxkpVC2y/MRTsqVI8vu/iQrDzZEgdow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kqB57MXnAcYi9CTkB/Tpl96+Rogsr5zpswRWsIxzfmw=;
	b=qg/inJE2H/yDErFAoyWJXmJUrfVYxF0dnurYDc3hsWvjt3bblK8qKgcQneO9Z+Evamg8
	 aL4BMyezuemT+zZq7amNx7qdcO9H14yJ+OEWS9KO2blnHiQ/Qu3ELMBa91ywaUfU1Z45P
	 x+u2u7gPGKl6UPV5+kxx8rtj4D0MJq/9dEcyJ5fAnj+98+lCanpEODiumNy/mKXLK+oBt
	 jU9aB3aocS6kYbn+kpACW7Uecnid1un7KRoeWnxm9wKguxyBrhOqND7TW0ynyUzU40MPG
	 v7lx59bxdq5dQBd2KACwHOPPMJt29ap0P+5A1mXKNAgbHyJhdgurI+kVr059QFxDJpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s1+xY81m;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AE17606A33E
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 15:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AE17606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s1+xY81m
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f05b465cd1so16589465ad.3
        for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 07:46:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796917618; x=1797522418; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kqB57MXnAcYi9CTkB/Tpl96+Rogsr5zpswRWsIxzfmw=;
        b=s1+xY81mjD+3JhU3IpfNnk2U3NNd9hSquoix5k9FhYGi3wkEH5z/eHaKmBiDjMGXap
         TZ+cW/lgBKZMqZhmnaQtzHe4nv9HtHxobnROQor5ajKwbfs9kSeJfio0wo8fl/g6kBXG
         8+xNQvN14sM3fhQt+Xp7B9p6bvBjctGHIHOk2/ywbERwatdPtfeNylEjUS0dVZlS4p2D
         yPVQirZVzP7fc9oEoQcaPrD2iEl7PXOsdZ37te1Lt4q5vE8Kh/yAtyhyG2TO+7yAKX4f
         BtyBP8r+h7/h2FPj5vmaCP02ml1zAZtL85lGGYqMTpystlPPsf8HEakU9x7D4kk/xqza
         oH7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917618; x=1797522418;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kqB57MXnAcYi9CTkB/Tpl96+Rogsr5zpswRWsIxzfmw=;
        b=oW5JNzwWSXuFug4ACfL+8vDVkNDhoR5GJfpxwXGM71PPCAvoid0BQbVjbsdrmOgwWh
         82GhVdnPB0/BjVUhQVyv9Xc1S5BYcWiUT1o/sCoRLJPlvFL+nhvbj2/SVDteZ3yANkj4
         F1Seiu95cEX1BR3wJDjNXKBQdahvgb0tXSPJcSg+h/FZweXH6/dijEx3pHjQ0VQJbbG+
         XOqRV6ErRrjEUDaNUC86riNX7w279sGKAukabRmKKa7tTsGcgX1DNDLYhw9JQ7nrxzf9
         Iyh8Yul77bJSz71WP2V7OsJn6Akyt1gBVQd03rDsKjHk6INtjxVe/E/ZVpB6rcaQj+/H
         Unmg==
X-Forwarded-Encrypted: i=1; AL+hErFcI0WQQhN1uk7onN/mqyArVkM8zxeEl1fAz/F4WwNGldHUuZKzQkMX7AzI0NKgsDLbSuFZwrMYi9w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlt+4rV1ySWCL2C3B7hYjb5cbSb9hFXp584wuKzXYo6J0dDUYq
	S3P7Q22q6RrMpYtdToDm86VDYT5+Bk0pHBclKGj6rPHvKbzmNtTCWcQm
X-Gm-Gg: AZFdTZcZZLq8e6ihW7zepNknq6O15tWBiQwpfR+z/zik2jIt250jADaSsDQzP4wxFiI
	yk22s0Oiy8/JjF+7Lpm2iwK0Dmtnx5YKgTNHYdl+bH5pZTFyTJ0yGLc7fm2GQDUOV8dGMnN3txE
	ne5dNoKM6LPCGGQVHRgitx42fdksco0tUPiKEbKbGKbEEKJFkLKjixF69fzWW6GOp5yjY0Bbgts
	2EYBnVCH2W2zbhlfT3SZcj3YDFMfHbc0yMn1C5Dfkvcm4WzCigVi1QGjSYb1emsUMEYNjdmujo+
	ZF4K5BhwSuvPhjogd12HUlMbgnTzbxLJoMtOmGl4ZtuqfG0NN5J7b2u5V0KvFq378RAqS6UqxMv
	962su97CwGJQMq2tjlJYP8ubNUPgpuv1IF0H8E8v4yHtpre8aDQI/DwtI0JOD/fo88wslYByulf
	KsMa8pFD7RptFkbL9zzVUxCeJ5ND8Ld12U/eY2pUfjsAmBO09RuoMCNFrTyZyCavzClxcTSC4+n
	8QUJv94VgnoMVDOojFUkNGEFfsf8iYWpZldr2Owz3giKgfg/4I3wDKVFTDLqWpgNShWjfEL4bvk
	XGLk5C69b4TDGT3J20j8g25nGpCvKSC07ryywan4PTPMMFYdiXKlUAH5ipzy6ZZLkVxFUrgA4m4
	AO9gQVLlIOuV0t5tQxSuh30mDWgIevnQUj776KNR3AB4=
X-Received: by 2002:a17:903:38c4:b0:2e9:8202:5083 with SMTP id d9443c01a7336-2f42c545815mr66850745ad.55.1796917617865;
        Thu, 10 Dec 2026 07:46:57 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2019-b2f0-1113-6111-8582-7f9b.dynamic-ip6.hinet.net. [2001:b011:2019:b2f0:1113:6111:8582:7f9b])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3319c3sm43770595ad.2.2026.12.10.07.46.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:46:57 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Mathias Nyman <mathias.nyman@linux.intel.com>
Cc: Yiwei Lin <s921975628@gmail.com>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org
Subject: Re: [PATCH] usb: xhci: Fix runtime PM usage counter leak in port bandwidth debugfs
Date: Thu, 10 Dec 2026 23:46:49 +0800
Message-Id: <20261210154650.50670-1-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <2c776bd6-f637-4095-af4d-18c4c62d36ad@linux.intel.com>
References: 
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

On 2026/12/10 21:04, Mathias Nyman wrote:

> On 12/9/26 12:52, Mathias Nyman wrote:
> > On 12/7/26 19:20, Yiwei Lin wrote:
> >> pm_runtime_get_sync() increments the usage counter even when it fails,
> >> and the error path here does not drop it. Use pm_runtime_resume_and_get()
> >> instead, which leaves the counter unchanged on failure.
> >>
> >> Signed-off-by: Yiwei Lin <s921975628@gmail.com>
> > 
> > Added
> > 
> > Thanks
> > Mathias
>
> Turns out I already had an earlier patch for this queued up:
>
> https://lore.kernel.org/linux-usb/20261129-s2p-c11-v1-1-104ac0679b2d@mbzuai.ac.ae/
>
> Thanks
> Mathias
>
>

I am sorry for failing to notice the duplicate fix.

Thanks,
Yiwei Lin
