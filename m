Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797969688;
	b=xwk27yrBflEBo8NZZFZNIKPK4jD5NO5/T2lB+1Kr9YmQjXwkPSwxvflqp3EP/dZpnTiQ
	 +WutIPFMDD7J4WJc/MLTQ5LcIoyEMdV9zJvAQuia114qSzs0ajY6wSzBODLkzg9PjchK7
	 Js/KeliXcd63sy18IpkhQU6dyOUYiEa/265Qosa8oHNtWQz1VPAm5WcdpMUAReXXFknoK
	 ahtAehzQahqPAXebohiboA5uVpoBBHli6J9d0SX1JFTCtZVqFkzNV8HE/U9MdCDDgvDmW
	 50utIADGvfRRO6WnDipGtYuJQpSMO3Gw0Xzv7t0R4dDbz7ImeRQMDP3SSuJ7PFzkiLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=7gBiyvQB14lmvjJ4FvfTj+9ahZTNy+msf+22NmSZnLQ=;
	b=kT/ziWggVf3PXxkkgzHRHp7H0Xa8UZKMpmc/oe/hQB6eH0CoSYeiRJYGCsrVKJ0zk8MG
	 lL3rjsaVA+4G5MAXNEj/x8QPPBSfKKMEQs/XGGWr6w04qSLEffe0S6npwuwLIvw14X+jH
	 MZfYseuVQGLbJiOirAFBSQZjor/m8jfNdJid9GrkGUhfTxXZrU3Q4JZaxdQQyaj/D8An4
	 lDimYQIVYOZcEXvUObECstQG70Us0qMLUQia6R4eL0My/jlaxjjciKb8gTX310/s0n44+
	 8QpSpx28ghj2gy+oqZh+NpERStjc3sEicRH60VovNs01Bwj/f3tPctweA4FdDHDF1Gg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LI5ivEMe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EF54606A337
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 20:01:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EF54606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LI5ivEMe
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b91abf6b56so7322077b3.2
        for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 12:01:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797969687; cv=none;
        d=google.com; s=arc-20260327;
        b=RKX04uZJJrmzRm/mSnHUwBRDCJX6fbnzqpUPpx5FJ/BzM3FKP3oGsuA3MsuLBYz29F
         D3YwR6MnQsbrjP/zt+ZHKmak2OVSaOPEXvXvmA9sVu2tqaQFpJrboyMso8BQjjzCq26M
         Thf48kMfKBQkFQCKKOM1+tr8FWy9zq/HvqzIG2BqmeiVSujyGWTdlTGLyG5DpXihS46g
         kUDecKlnekM46ggciNdvijNROneGREIEETcVzBsYxpO0oIg1nO1JOU3d/Sd6hxoBA8C+
         S4SXcpH+ePiUMG0LxsmChAGH6NwgbPg4Xlij//BN53WlEHwCuzwnLVqshySr0yTTN7DS
         sLNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=7gBiyvQB14lmvjJ4FvfTj+9ahZTNy+msf+22NmSZnLQ=;
        fh=MdbSaWPIa03de+lEILBuxuhZas8kl4P8Ush8JJZ6fmE=;
        b=AIwQwpzFG02ChYvZ9OLW4PUGv1OXQLg3Bxb+Xq1cyc+Fk0XJFxdG/O5bDzT1uXoa6i
         HNwz4933QFA8dqNjpln80ch8f4ojgovCjq/nqmGAppRI88t8zLO7zuK9hhaPuwMkkttG
         oQLdS7GYPh2QsXKSp738LxYWzQbs8TvK3SFDIjVJzjbhfuqAkLmgCOKFsDU1juWEEvf2
         X9Lx/unPN2SNbZZv5bZ5R1stAkjF6mmgiiM433R+sn/Z4WHA7CWbzyyGa3mUjZjK/SIR
         NjCAg8ry5eA31subf/EWXamLKtnuZstNrfo95jkS3Dk2oKT0frqzfOUY+diItUfVJB37
         mZVw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797969687; x=1798574487; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7gBiyvQB14lmvjJ4FvfTj+9ahZTNy+msf+22NmSZnLQ=;
        b=LI5ivEMe4r+Lvu9am3L4LE+8hzrMlVunAHlG4ddyvZfIz5Ob8RHxsR/cPL0kAOWGCb
         a8ANbzckvf27UonXbY1fVJb6Tmf6VSzomDEGONjRN6qBI8WweAWNaQsRIzZhKKOQg8a4
         dEiUH9um6aVWwQ2AgKuKLovpGFCG+G02FpE/PvuMnUr2d21e519PH5iOytK2xWWW26NN
         Ebrjx63wKqc8E8pnlaR/PTK5nEo2lCtOravZlLFqWaurQXcIgYAxaw1Vm8ejyWRN+RoB
         FvyfgzqLCE6fuOeti2TanPS6z+y622gSEphZJlood6Ds5b+N3C3Y8eVJdEcxzqHZMC0e
         9Agg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797969687; x=1798574487;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7gBiyvQB14lmvjJ4FvfTj+9ahZTNy+msf+22NmSZnLQ=;
        b=iCY141Yi5HW3jdS+95bMwBUdYTJve2iAvzMDWtpHRgWriRem98BnKO4ZNz0O7r/KMH
         wKnaeKZcDKdK3lk/p3anCLFfBPqKr9Gko+UeBk08gscWdL+fLNKI3t6TzbmNhFGIq8oB
         298JiyePYtBIgrJDz3tOLKD7JFlCPXi8/9yoPTldMcvmkcjffSoOtOqZfHFFVXTpVCot
         kIsPLp+ETppMXWZrskqicgKoQD2+dzCt7DAzdDDyxgIBnx/U4fySOcEimJ0WDe2ky5We
         oEU5pkR4CMSYtr1UIZWOOSidowDRwl/q3XGMwTHYr3RLQdCZ4RbcCeZvrL7o8hnJgOLn
         wdKw==
X-Forwarded-Encrypted: i=1; AL+hErG1YJt7t0BUqxg4bJ+hgoe4zPV9sHj4tNEz9aUnOnngl4ors287O9LbC8bJjRMR0AviA+5YA5NnDQE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFY97gUC7TpO+gIs5Dp0Efk/2b3Bql7bJzmVe+1etfh+xrttirQ
	k01NA0A9eF3UIqLjqVjJaN+EjpPmzdkkWOt8CROjOE2j0gp5F8gu2ahsGvURn2bExBOV8gjw5C7
	4/LPWvNu1PxySAE7TdvO2x7qn5VLIdog=
X-Gm-Gg: AZFdTZf/z5MGhRVGD5w8YwiGW46bG2NPb8j5ABmzOHwpIaulGknntZkjH8oIzQXdb3f
	C8UMXr4HdfnODibnM1+XJ13BhqSciKl0zhAiI1Q3w+amRA+9SwMi7xalzaIVCM2V4qeti8KlViW
	V/EqhDyA9BGOaNaqZtumSC7hL9jDMIAtCD0o/nl9KZJR5qfLS/u755hrwfxh0qsWgyZNP3XvFc8
	8vxD9oBX2wLv9Stz2EXbhdlWjKRNfHfJT3x63eJP9qFQcOzVHP5gi0+gz7Oosa+EvQug7DWFHCr
	0wogxcpnWZgfb7v+jW/+kRSFAgTNyglOAlytuXqaBY6qOXu8GkDDg16n16NPIpmzxCFfpfOQ2jF
	soZ/p4aaLn1PjSrfm715sTq76JJ9yxGyyQmDdVGEklXn6JxCO/DbchDzjlVvPjOvTnAtJB39dr5
	Nmh6m0L2Rn6VKTo2n6dYOm47hdlL5h3OmMWNby3fhRPk5cRA6DdZSGm+iWJYFb1c/USHiilOIzP
	1CMhXgShXxbuX4aH0auCe9JJwEY8882pV6Nr7nRh0ea0g==
X-Received: by 2002:a05:690c:3181:b0:8b9:bdc:e81c with SMTP id
 00721157ae682-8b9192f5639mr9938837b3.25.1797969686576; Tue, 22 Dec 2026
 12:01:26 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222162625.500011-1-mezigore@gmail.com>
In-Reply-To: <20261222162625.500011-1-mezigore@gmail.com>
From: Peter Walker <peter.walker78@gmail.com>
Date: Tue, 22 Dec 2026 20:01:15 +0000
X-Gm-Features: Aa3M54oEUWwEgQNPtBGy-vr11xtcBpOCJKkhrRe-KVkCKFwl8oIXi4mN2ddGcy8
Message-ID: <CAPv=dGDTj893-cC=dVHcALiC18ZnC80hsHw-4pCDW_mdewqN8Q@mail.gmail.com>
Subject: Re: [PATCH v3] usb: typec: ucsi_acpi: Correct the connector count on
 Acer Predator Atlas 8
To: mezigore@gmail.com
Cc: heikki.krogerus@linux.intel.com, gregkh@linuxfoundation.org, 
	linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi David,

On Tue, Dec 22, 2026, David Melikidze wrote:
> - Commit message shortened to the wording Heikki suggested. The code is
> unchanged from v2.

Sorry for the slow reply. To answer your question from v2: yes, connector 2
answers GET_CONNECTOR_CAPABILITY on the A14-61M, with the same value as
connector 1:

0x10007 -> 0x3e7
0x20007 -> 0x3e7

I then tested your v3 on it (BIOS V1.29, kernel 7.3.9-ogc1.1), with one more
DMI entry using the same ops. Only ucsi_acpi was rebuilt, typec_ucsi is the
stock one:

DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
DMI_MATCH(DMI_PRODUCT_NAME, "Aspire A14-61M"),

Stock module: 616 "bogus connector number in CCI: 2" messages in the first
6 minutes after boot. With the patch: none in 9 minutes awake, including
after unplugging the charger, which could also start them, and after a
2 minute s2idle suspend.

Both ports register. A charger in the rear port shows up as a PD partner on
port1, and in the front port on port0, at 20 V 3.27 A in each. On unplug the
partner goes away and the supply reads online=0. I only tested charging, not
data or display.

"UCSI_GET_PDOS failed (-70)" is still logged, as it was before the patch:
four times at load (two with the stock module) and once each time I plugged
the charger in.

If you add the A14-61M entry, feel free to include:

Tested-by: Peter Walker <peter.walker78@gmail.com> # Aspire A14-61M

Thanks for picking this up.

Peter
