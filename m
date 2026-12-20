Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782353;
	b=fGfcKD+L5DnWAImQSCI4LfBLhU+Y1DwStPtgnVerJZLSIeWjpzqytnbKqb0KWBr2VbTV
	 8TSvCPjGbROqI46oa/joIyc9wMVLe/YbZrn63QgvDobMU5BkwbEKtYNzyU6RxYsdSuu5m
	 3r4a8UAhmttaAwpZF1HEVs7tClhP7Ae+nGMSsEAU0ggS3rfW/PAAGqPzVj0Fz//BhZEVC
	 xzAU5509eidq9Om5tfGW6hrPv78YOz2jFRhCE2Ff/3XD3hgilVg6FqX1rs+pcEzS9zUs4
	 gHVD02OznbQByeWZJxgsRvRVBhDfv6cHfPWo4xqb3CnUTUfDfZJR8mimB3irNDSs80Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782353;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lqpeivwIF//um4AUluyxDKFLqpquSjP4FlmyzvatEfY=;
	b=DS90pKgieseNvHp5I5Beac5ZKg1o4kKqXC/hDlkPh9RTIQhVDdPX09M3uhE+p3OsKbCG
	 p5TKQvBWJgzHmSnelzj5sLJlAbCYCmcwYgATgfI8cYk07m42VGyoIXzAyi9DUFsWi2lDN
	 7SaRhbYSTeTYcuJEGZB8QjrwHfRtZ/6gsZI6Vh1pHGWPM6swDCHTXuyXAdsitA1UzptGJ
	 tVrccPzaAH/+5gcMqXdPy7IR3prIxslT259IZGB7pIOpJ3fDP8zsfH5QvDS//MKB1Z1gD
	 AVsMZffEt35D9uMRptbkUjkzKLQe7NXW3ws8Sh3P4/C3B2wyKpgBIWG1XSsJELoBlmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pAiocgXE;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9662F606A31A
	for <linux-usb@vger.kernel.org>; Sun, 20 Dec 2026 15:59:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9662F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pAiocgXE
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94b0361b7cfso355181685a.3
        for <linux-usb@vger.kernel.org>; Sun, 20 Dec 2026 07:59:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797782351; x=1798387151; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lqpeivwIF//um4AUluyxDKFLqpquSjP4FlmyzvatEfY=;
        b=pAiocgXEfDwp3DW++m+zMgX0Isy6NX3oEytRyvHwvK8kBvSUrGwe5Vp6164q8bVVyw
         oxmy8tQtG1u0h9e74LgwgXqms5QETW467ORtb0vsM4LsKS0KEhCaQeT1yhDHP2pacVj5
         Nc5DvumfUWQ71ionSeCNXVkwT2CJRdbaahU7yFHrh0wGGUIFv9jocMm6l1PHCr/PrQpg
         k18LzOo5WyQ5Z7Jy2gBmWu3V9eOvdZ5bp/ZT8zgbEIGC6c/vCmh0qj6NuwmEPZX4s8C/
         4l/RRLQd+bIeSRC10l9W9OoyLgAjSs43WDFhSQXDP86fFGyeHcgH6s+I9gBfXStpMdaH
         pTrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782351; x=1798387151;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lqpeivwIF//um4AUluyxDKFLqpquSjP4FlmyzvatEfY=;
        b=ySLKYs3adJSY+Oc/RaTMvhFLDByrO37uPAHyB8c+a17WWSXViQHauHAfK8Zh2Mr16h
         k3Cj/+E9Z8VINMwJXPu3s8TxKh+5PLA2zRs6rKVGJtSIFP3kLo9L9RsFDSnE8V71dSwv
         bV9X0XwPHmSOf0jOVV4BURNJpn4xLd5lLH1/3vOPwDyNtxjgGU7tMNug7jPPFezgOl2Q
         z605p4A2WCM+4+A3aIq2E/YppALdMA7ybDydyOmx3rM0qk/0XBxuhc6KD9OFf478+ezv
         ZdU5eIn5cdAQREhEVn6K+Dx6c6qAOP/dZrkOC7hzK8lBfPZDcx3ibCRTB/HTUWP+YVns
         YYFg==
X-Gm-Message-State: AB4q+uG4LmVoCcPQ5eRkr06nB6NBqVMqEQrRW16ySgD7EPTyjgJ6QLTN
	XBuJWjYZGMnyaKTfTDZyieCsnKKrZlJnDX5FoohVMI5xxfTNAL49iVK/co0eByS5KbM=
X-Gm-Gg: AZFdTZfJ70YUkH7xpuzrROX8+o1he8kht8Tbj62DbJd9VA4jqhznWHilaKihaoRpc/o
	7X+/lxgZIC0DFHHOFi2icZ9rdHCeTgC2mshvrQkNx4nsNNXJ23jQS5VK3WuoN2BvfagChADoDVh
	+0nBLWTCK1S27Mks7CBWNUguB0wNO6bAWtncyENHzdYaMB3kLBde/c3wynfrk8SiJr5cHSknlE3
	BkC/PaYTsfTXhj0pB7sV4VeTxhNDCyb5UZB4fOzQ5RWmabyIVUrY82yNDQHEzD3rDEx+B+/dEuX
	F+IaoU63ZvXLRXPgGN67RQhkVDKPDUoT+K/eu3o6WshICOd3hk5qv5ZiKwgywaK76emx31JIe8r
	XO0PFvCmNcKVVzLjbrijq9Xg3UGK0By0Lhqj76GWQ7OOSraBNw0rEn+URyz3YvnYHuji/xgTLPy
	gXw/TsePYBsnuBhcWbX5HORWkCcfD39tMubVZeCzRM9Jaypzj7poFkaKh2nSKJdys8zrX7wbMx9
	ouRA5omMbA8dWEk/3VKFLJKj8uIhmq1Vd1DfT2L6rVkT/gni2noDgQw4VMf/jQfUvtKMw2SJ0lR
	1cbPliL0K5KH4c2Fr9JytJDXAVVaC33P/GZBQMa0MLhnptdF/ufjdHddka8io5hJkxl5tfK0Gfe
	85SUxJM2Axg==
X-Received: by 2002:a05:620a:5391:20b0:94c:9152:66c2 with SMTP id af79cd13be357-951de76c26cmr580208785a.57.1797782351322;
        Sun, 20 Dec 2026 07:59:11 -0800 (PST)
Received: from [127.0.1.1] ([2600:4040:5e20:f100:fdcc:ae49:a074:6f72])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df522e35sm361478985a.24.2026.12.20.07.59.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:59:10 -0800 (PST)
From: "Adam W. Willis" <return.of.octobot@gmail.com>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Cc: linux-usb@vger.kernel.org,
	gregkh@linuxfoundation.org,
	konradybcio@kernel.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v2] usb: dwc3: gadget: Don't let error recovery race with suspend
Date: Sun, 20 Dec 2026 10:59:04 -0500
Message-ID: <20261220155904.546259-1-return.of.octobot@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <ayXH88Zg_cQZXG-z@vbox>
References: <20261214004703.2160692-1-return.of.octobot@gmail.com> <sashiko-outbox-267555@kernel.org> <20261214012104.2171729-1-return.of.octobot@gmail.com> <ayXH88Zg_cQZXG-z@vbox>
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

On Sat, Dec 19, 2026 at 01:04:47AM +0000, Thinh Nguyen wrote:
> Please hold off on v3. I think the whole recovery flow needs rework
> rather than more locking. Could you give the diff below a try with your
> setup on top of Greg's usb-testing?

Tested, with one caveat: the phone can't boot usb-testing, so I ported the
diff to its 6.12.122 kernel (with Google's out-of-tree dwc3-google glue) in
place of my patch. Two hunks needed their context adjusted; the changed
lines are yours.

Same test as before: USB data toggled off and on through the role switch,
with adb traffic both ways and CPU load. 75 cycles, 10 of which hit the End
Transfer timeout. No reset, and the gadget enumerated normally after every
one of them. All ten look like this:

  [ 7179.883237] dwc3-google a200000.usb3: _dwc3_google_set_role none
  [ 7179.885496] dwc3 a210000.dwc3: end transfer failed: -110
  [ 7179.888649] dwc3 a210000.dwc3: end transfer failed: -110
  [ 7183.241460] dwc3 a210000.dwc3: Unable to recover the controller
  [ 7183.288930] google_usb_phy a1ba000.usb_phy: Google PHY teardown
  [ 7183.289740] dwc3-google a200000.usb3: Disabling USB top power

So the controller stays powered until the work is done, and a failed
recovery no longer leaves the gadget dead. That covers both failures I
reported.

Two observations:

- The work ran in all ten cases, so on this path the timeout is raised
  outside the window where stopping is set. Each one still spends about
  3.35 s polling DSTS.DEVCTRLHLT with the host gone before it gives up.

- The phone's screen was off this time, so it also entered system suspend
  in many of the data-off windows, once 2.8 s after a timeout while the
  recovery was still running. No problems there. It is also why the run
  ended at 75 of the planned 150 cycles: my test loop stalls while the
  phone is suspended, and the host side gave up waiting.

I can rerun this or test a follow-up if that helps.

Thanks,
Adam

