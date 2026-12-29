Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544816;
	b=qEfUgmmAIjG7ov9TNwou0U9eK6KzpMvMo/0KosfTPomYUH4Jt6uGndbRjrHgPUIALNkP
	 0hEoX281hLQlyCk90b6fd84ow5gOivXmIulTm+pl0Ti7gdPI9M2q+WXnHFCJrU0ngd4lH
	 P485o0NDwMBs5kwBGNKPxbQkbOBR2f/3LcqBxHfBdF1S7b/TG/ZxIRV/XaMZH0zRzNxJP
	 LuXJagUV4DjMzhz5ofo1ct4ZbAwmUwPC0dChcGPqvKNk+jIrUlZaj/mENCC/fGp+YYMFl
	 toctA6GCoeglMQ4P9aMr5eqPVFIaBJFwqpVH2fzGCTPshMcNfOWCh6ghkQxNgHmzreg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1fLcvo4R+X7RVOzQuQ6R6gRCFMRVBuJgo4QCmEvD1XU=;
	b=Mk+jU0ejMgTB0S14sYrJPt5u9W23a5DcoVZ594TfHOVXQCJzwULpwYWkUhPpp4wITMtr
	 QhEPE1fcPba1PbAK9v68u6a1/04KE6gCqir9/zZBvXS74xEFNUZzJryA5wKM3Wlwlgtjh
	 IsL/y61jwKwqSW4YovFSxU02tKZ/xjnJaGUct02q8b+yR/1kO1EtdT/yyY+NHUf2hKv0L
	 RTCIHGoJwEcQTtjmZZrOPE6WJ3D3N5eksrXVErtKjWAaeowebn7ozXy5kF1Zm23Ce94Kw
	 v2Al1b6SKicjL1E5rzHMHxFSXqfU/3QtvaaLA2NBbyCPwXMSz38osIE4jF2JyLRhDjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u8j9uelQ;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 642CF606A685
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 11:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 642CF606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u8j9uelQ
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce1b9b956ecso2635926a12.2
        for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 03:46:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798544815; x=1799149615; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1fLcvo4R+X7RVOzQuQ6R6gRCFMRVBuJgo4QCmEvD1XU=;
        b=u8j9uelQmmKsszb5OYMlRAyFnFyq9hva/+1uEoAoUMlzoOB8nERZljJbjvyqrIshty
         +GP9GbjXZkON0mipgk2dhxx3ZCjLNAkWKwjadilakoW/T9gKzTkqTe+YhWF4K3Czn9u6
         U4JWb0sPsNGb2toQnpk/AEA6E89DfIVczwJLUIruPAQoEDkTfkg9u5qTF75Pjxxo5JB8
         v3YzNjbewieiqDJzBjUU84jBJAblYJK78n5doMZ3qAcHD4zLK4GdxlaO/HH7mUkZRbi3
         IH3NeFitGQNoo0QhvraxCmU4oPqshRlFplOxARrdNnSRPkje/ya/pMJo11I6abyYK9tN
         YcxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798544815; x=1799149615;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1fLcvo4R+X7RVOzQuQ6R6gRCFMRVBuJgo4QCmEvD1XU=;
        b=qmk4QFPacIVaKz3JBmi7p7hq0donN6JUpl3wX5AryVBhsgM94Op03UMvL+E5D3oN1b
         sck+aafUVIls9YgSc9z1J0olxxkBbfpzbiCOx99G/XLzqJ1vFyGg3JDUkSr4nEvsP7tz
         iV57mEYWdCnITntLPotA1zE9LXpMFUXZn/w5N/bpEMFrieYErVVt7StI/kW5TsTtgVHZ
         UK8L9UaWEugy6Hpz1nnROSlaGlPkH2vkULI6bQ8FNQaxBnrh+Lu3l0Y3a9TGxXBMKY5V
         ar7JLGinK5lcq+Bt7jcowZ6wAF51a4ahILLlp9T3lXP8lpIarnCzIpmTv3Wxw+xUOiek
         ZdIQ==
X-Forwarded-Encrypted: i=1; AL+hErHh/TH1DvfWgVeChvpo2uJePgr3eZAQbw/NAAvISyn3W6fPqmaYWQd7OQ1hsTPrYCAvPIMJiAAXapo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtlRXRjLxTkWqFZhcR9SZ/BMz/s+0ppIh5TJB0J43DbWpxMIQN
	p5jWQPZIXZFk0RWbHbM1RiETsR6LussvWOAZQ4bReqXjyJWq4AiJI1FS
X-Gm-Gg: AZFdTZf55dWSicFmtK0RUQ+OgF2Fgap6mnZUpCbD4/EX0Cw7gc87TSpb1vXN2UkllGG
	2CEiM9/W622jS36QAMVFdT18WnM7cT+CCA0bKmLZtv/8ATdbbKoJr6n6uCC+ZWFRLXgRWbA0XpF
	F11euODPQZsOnDvAtkIpGxS1+/wApBCbVAf34MdvQ3LBrF8Uulx7nKs4FQT8qUaaoWItU41W68+
	Eza2QSPRBG8YjoHY+ZqB36AAqTv61N2dHocpSFFif5O1QytW4S2rn+1nj98RmRZg+uSvbT6ogUl
	+8xfPZ1zah4g7GrmZHq+UonnUSY/E9iWpUNmsZTxhwFN8TU7EMpWP1ZpNDLtiM5+1XYsFg2oJk0
	VYFz3yxygMPGwqkUzM5rmuYa6vhc1qnrc+o5MeuT+aZOMziXibZAn6Lz7gaHhWG+AcJ4wQ4CBmC
	aYw5uPlB7qD0iohmMFS//PkzLWDu6/kvR8Y9UZdPwHw0wj/O9kWRq3raKP3CgZeFOl8PGBY1n3V
	L3KYk3zhLX/OmlDBVSto3jqtk0G7DL2j6A3dmLlnPqIE8rLIESq19hZOnq3uZEwS4k0NWzSV2Lt
	rHqk82zyD8WW1WN8apZf2vBr5dJ/UtV4URxa/rUQFLG54LTtQ/32z98zVdcB0bZBDcKrKS1eVa8
	p4O545nJLfkVLnpRC4qZyVhKkF6CXkpAByWYFkF83tHMDQClU07r5vpYribSgBgf0Nwk=
X-Received: by 2002:a05:6a21:3b8f:b0:3e2:8e5b:2a8a with SMTP id adf61e73a8af0-430dce3a2ccmr21267714637.31.1798544814141;
        Tue, 29 Dec 2026 03:46:54 -0800 (PST)
Received: from fedora ([187.120.159.107])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm62447566eec.28.2026.12.29.03.46.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:46:53 -0800 (PST)
From: Guilherme Giacomo Simoes <trintaeoitogc@gmail.com>
To: shivam.deolankar@gmail.com
Cc: aichao@kylinos.cn,
	gregkh@linuxfoundation.org,
	joshua.crofts1@gmail.com,
	linux-usb@vger.kernel.org,
	nkapron@google.com,
	nogikh@google.com,
	skunkolee@gmail.com,
	tiwai@suse.de,
	trintaeoitogc@gmail.com,
	x-professor@outlook.com
Subject: Re: [PATCH] usb: gadget: f_midi2: add state flag to avoid use-after-free races
Date: Tue, 29 Dec 2026 08:46:41 -0300
Message-ID: <20261229114641.211520-1-trintaeoitogc@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228205047.24786-1-shivam.deolankar@gmail.com>
References: <20261228205047.24786-1-shivam.deolankar@gmail.com>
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

Shivam Deolankar <shivam.deolankar@gmail.com> wrote:
> Could you add the KASAN report and the reproducer to the changelog? It
> would help me follow the race. Which tree is the patch based on? I
> couldn't find f_midi2_usb_ep_disable() in mainline.
of course, my bad, I'vq should put the link to my previous patch here in this
PATCH. I introduce a f_midi2_usb_ep_disable() and when we was discuss about
this previous patch, we talk about a possible race condiction that would can
lead to a use-after-free.
https://lore.kernel.org/all/20261214214605.33307-1-trintaeoitogc@gmail.com/

I create a reproducer to midi2 and midi1:

test_midi2_race.c:
```
#define _GNU_SOURCE
#include <dirent.h>
#include <errno.h>
#include <fcntl.h>
#include <limits.h>
#include <pthread.h>
#include <sched.h>
#include <signal.h>
#include <stdarg.h>
#include <stdatomic.h>
#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/mount.h>
#include <sys/stat.h>
#include <sys/sysmacros.h>
#include <sys/types.h>
#include <time.h>
#include <unistd.h>

#include <linux/usb/ch9.h>
#include <linux/usb/audio.h>
#include <linux/usbdevice_fs.h>

#define CFG_ROOT	"/sys/kernel/config"
#define GADGET_NAME	"midi2_race"
#define GADGET		CFG_ROOT "/usb_gadget/" GADGET_NAME
#define UDC_DIR		"/sys/class/udc"
#define USB_DEVS	"/sys/bus/usb/devices"

#define REPRO_VID	"0525"
#define REPRO_PID	"a4a2"
#define REPRO_VID_CFG	"0x0525"
#define REPRO_PID_CFG	"0xa4a2"

#define N_WRITERS	2
#define N_URBS		8
#define URB_BUF_SIZE	512

static atomic_int stop_flag;
static atomic_int pause_writers;
static atomic_int writers_active;
static atomic_ulong write_count;
static atomic_ulong urb_count;

static int raw_fd = -1;
static int usb_fd = -1;
static int midi_if = -1;
static int midi_in_ep = -1;
static int midi_in_type = -1;	/* USBDEVFS_URB_TYPE_* do IN do alt1 */
static char udc_name[64];

static void msg(const char *fmt, ...)
{
	va_list ap;

	va_start(ap, fmt);
	vfprintf(stderr, fmt, ap);
	va_end(ap);
}

static void die(const char *fmt, ...)
{
	va_list ap;

	va_start(ap, fmt);
	vfprintf(stderr, fmt, ap);
	va_end(ap);
	fputc('\n', stderr);
	exit(1);
}

static void pin_cpu(int cpu)
{
	cpu_set_t set;

	if (cpu < 0)
		return;
	CPU_ZERO(&set);
	CPU_SET(cpu, &set);
	(void)sched_setaffinity(0, sizeof(set), &set);
}

static int write_str(const char *path, const char *str)
{
	size_t len = strlen(str);
	ssize_t n;
	int fd;

	fd = open(path, O_WRONLY);
	if (fd < 0)
		return -1;
	n = write(fd, str, len);
	close(fd);
	return n == (ssize_t)len ? 0 : -1;
}

static int read_str(const char *path, char *buf, size_t size)
{
	ssize_t n;
	int fd;

	fd = open(path, O_RDONLY);
	if (fd < 0)
		return -1;
	n = read(fd, buf, size - 1);
	close(fd);
	if (n < 0)
		return -1;
	buf[n] = 0;
	while (n > 0 && (buf[n - 1] == '\n' || buf[n - 1] == '\r'))
		buf[--n] = 0;
	return 0;
}

static int path_exists(const char *path)
{
	return access(path, F_OK) == 0;
}

static int find_udc(char *out, size_t size)
{
	struct dirent *de;
	char first[64] = "";
	DIR *d;

	d = opendir(UDC_DIR);
	if (!d)
		return -1;

	while ((de = readdir(d))) {
		if (de->d_name[0] == '.')
			continue;
		if (!strncmp(de->d_name, "dummy", 5)) {
			snprintf(out, size, "%.*s", (int)size - 1, de->d_name);
			closedir(d);
			return 0;
		}
		if (!first[0])
			snprintf(first, sizeof(first), "%.*s",
				 (int)sizeof(first) - 1, de->d_name);
	}
	closedir(d);
	if (first[0]) {
		snprintf(out, size, "%s", first);
		return 0;
	}
	return -1;
}

static void mount_configfs(void)
{
	mkdir(CFG_ROOT, 0755);
	if (mount("none", CFG_ROOT, "configfs", 0, NULL) < 0 &&
	    errno != EBUSY)
		die("mount configfs: %s", strerror(errno));
	/* /proc e' usado apenas para achar o card do f_midi2 */
	mkdir("/proc", 0755);
	mount("none", "/proc", "proc", 0, NULL);
}

static void cleanup_gadget(void)
{
	char path[512], sub[800];
	struct dirent *de;
	DIR *d;

	if (!path_exists(GADGET))
		return;

	write_str(GADGET "/UDC", "\n");
	usleep(200000);

	d = opendir(GADGET "/configs");
	if (d) {
		while ((de = readdir(d))) {
			DIR *cd;

			if (de->d_name[0] == '.')
				continue;
			snprintf(path, sizeof(path), "%s/configs/%s",
				 GADGET, de->d_name);
			cd = opendir(path);
			if (cd) {
				struct dirent *e;

				while ((e = readdir(cd))) {
					if (e->d_name[0] == '.')
						continue;
					snprintf(sub, sizeof(sub), "%s/%s",
						 path, e->d_name);
					unlink(sub);
				}
				closedir(cd);
			}
			rmdir(path);
		}
		closedir(d);
	}
	rmdir(GADGET "/configs");

	d = opendir(GADGET "/functions");
	if (d) {
		while ((de = readdir(d))) {
			if (de->d_name[0] == '.')
				continue;
			snprintf(path, sizeof(path), "%s/functions/%s",
				 GADGET, de->d_name);
			rmdir(path);
		}
		closedir(d);
	}
	rmdir(GADGET "/functions");
	rmdir(GADGET);
}

static void setup_gadget(void)
{
	char path[512], target[600];

	if (mkdir(GADGET, 0755) < 0)
		die("mkdir %s: %s", GADGET, strerror(errno));

	write_str(GADGET "/idVendor", REPRO_VID_CFG);
	write_str(GADGET "/idProduct", REPRO_PID_CFG);
	write_str(GADGET "/bcdUSB", "0x0200");
	write_str(GADGET "/bcdDevice", "0x0100");

	if (mkdir(GADGET "/configs/c.1", 0755) < 0)
		die("mkdir configs/c.1: %s", strerror(errno));
	if (mkdir(GADGET "/functions/midi2.usb0", 0755) < 0)
		die("mkdir functions/midi2.usb0: %s", strerror(errno));

	snprintf(path, sizeof(path), "%s/configs/c.1/usb0", GADGET);
	snprintf(target, sizeof(target), "%s/functions/midi2.usb0", GADGET);
	if (symlink(target, path) < 0)
		die("symlink %s: %s", path, strerror(errno));
}

static int find_usb_device(char *out, size_t size)
{
	struct dirent *de;
	DIR *d;

	d = opendir(USB_DEVS);
	if (!d)
		return -1;

	while ((de = readdir(d))) {
		char dir[512], p[600], vid[32], pid[32];

		if (de->d_name[0] == '.')
			continue;
		snprintf(dir, sizeof(dir), "%s/%s", USB_DEVS, de->d_name);
		snprintf(p, sizeof(p), "%s/idVendor", dir);
		if (read_str(p, vid, sizeof(vid)))
			continue;
		snprintf(p, sizeof(p), "%s/idProduct", dir);
		if (read_str(p, pid, sizeof(pid)))
			continue;
		if (strcasecmp(vid, REPRO_VID) || strcasecmp(pid, REPRO_PID))
			continue;
		snprintf(out, size, "%s", dir);
		closedir(d);
		return 0;
	}
	closedir(d);
	return -1;
}

static bool usb_device_present(void)
{
	char dir[PATH_MAX];

	return find_usb_device(dir, sizeof(dir)) == 0;
}

static void wait_usb_present(char *dir, size_t size)
{
	int i;

	for (i = 0; i < 200; i++) {
		if (find_usb_device(dir, size) == 0)
			return;
		usleep(50000);
	}
	die("dispositivo USB %s:%s nao apareceu", REPRO_VID, REPRO_PID);
}

static void wait_usb_absent(void)
{
	int i;

	for (i = 0; i < 200; i++) {
		if (!usb_device_present())
			return;
		usleep(50000);
	}
	die("dispositivo USB nao desapareceu apos o unbind");
}

static int read_int_attr(const char *dir, const char *name)
{
	char path[PATH_MAX + 40], buf[64];
	char *p;
	int val = 0;

	snprintf(path, sizeof(path), "%s/%s", dir, name);
	if (read_str(path, buf, sizeof(buf)))
		return -1;
	for (p = buf; *p >= '0' && *p <= '9'; p++)
		val = val * 10 + (*p - '0');
	return val;
}

static void wait_configured(const char *dir)
{
	char path[PATH_MAX + 40], val[64];
	int i;

	for (i = 0; i < 200; i++) {
		snprintf(path, sizeof(path), "%s/bConfigurationValue", dir);
		if (!read_str(path, val, sizeof(val)) && val[0] &&
		    strcmp(val, "0"))
			return;
		usleep(50000);
	}
	die("dispositivo USB nao foi configurado pelo host");
}

static int open_usbfs(int bus, int dev)
{
	char path[64], dir[64];
	mode_t old;

	snprintf(path, sizeof(path), "/dev/bus/usb/%03d/%03d", bus, dev);
	if (!path_exists(path)) {
		mkdir("/dev/bus/usb", 0755);
		snprintf(dir, sizeof(dir), "/dev/bus/usb/%03d", bus);
		mkdir(dir, 0755);
		old = umask(0);
		mknod(path, S_IFCHR | 0600, makedev(189, bus * 128 + dev));
		umask(old);
	}
	return open(path, O_RDWR);
}

static int get_config_desc(int fd, unsigned char *buf, size_t size)
{
	struct usbdevfs_ctrltransfer ctrl = {
		.bRequestType = USB_DIR_IN | USB_TYPE_STANDARD |
				USB_RECIP_DEVICE,
		.bRequest = USB_REQ_GET_DESCRIPTOR,
		.wValue = USB_DT_CONFIG << 8,
		.wIndex = 0,
		.wLength = size > 4096 ? 4096 : size,
		.timeout = 2000,
		.data = buf,
	};

	memset(buf, 0, size);
	return ioctl(fd, USBDEVFS_CONTROL, &ctrl);
}

/*
 * Acha a interface MIDISTREAMING (classe audio, subclass 3) em alt 0 e o
 * endpoint IN do alt 1 (MIDI 2.0/UMP).  O IN do MIDI2 e' interrupt
 * (USB_ENDPOINT_XFER_INT) e o OUT e' bulk; aceitamos qualquer IN.
 */
static int parse_midi_desc(const unsigned char *b, int len)
{
	int off = 0, cur_if = -1, cur_alt = -1, cur_midi = 0;

	midi_if = -1;
	midi_in_ep = -1;
	midi_in_type = -1;

	while (off + 2 <= len) {
		int dlen = b[off];
		int dtype = b[off + 1];

		if (dlen < 2)
			break;

		if (dtype == USB_DT_INTERFACE) {
			if (off + 9 > len)
				break;
			cur_if = b[off + 2];
			cur_alt = b[off + 3];
			cur_midi = (b[off + 5] == USB_CLASS_AUDIO &&
				    b[off + 6] == USB_SUBCLASS_MIDISTREAMING);
			if (cur_midi && cur_alt == 0)
				midi_if = cur_if;
		} else if (dtype == USB_DT_ENDPOINT && cur_midi && cur_alt == 1) {
			int addr, attr;

			if (off + 7 > len)
				break;
			addr = b[off + 2];
			attr = b[off + 3] & USB_ENDPOINT_XFERTYPE_MASK;
			if ((addr & USB_DIR_IN) && midi_in_ep < 0) {
				if (attr == USB_ENDPOINT_XFER_INT) {
					midi_in_ep = addr;
					midi_in_type = USBDEVFS_URB_TYPE_INTERRUPT;
				} else if (attr == USB_ENDPOINT_XFER_BULK) {
					midi_in_ep = addr;
					midi_in_type = USBDEVFS_URB_TYPE_BULK;
				}
			}
		}
		off += dlen;
	}
	return (midi_if >= 0 && midi_in_ep >= 0) ? 0 : -1;
}

static void claim_interface(int fd, int ifnum)
{
	struct usbdevfs_disconnect_claim dc = {
		.interface = ifnum,
		.flags = 0,
	};
	unsigned int n = ifnum;

	if (!ioctl(fd, USBDEVFS_DISCONNECT_CLAIM, &dc))
		return;
	if (!ioctl(fd, USBDEVFS_CLAIMINTERFACE, &n))
		return;
	die("nao consegui reivindicar a interface %d: %s",
	    ifnum, strerror(errno));
}

static int set_interface(int fd, int ifnum, int alt)
{
	struct usbdevfs_setinterface si = {
		.interface = ifnum,
		.altsetting = alt,
	};

	return ioctl(fd, USBDEVFS_SETINTERFACE, &si);
}

static int usb_ctrl(int fd, uint8_t reqtype, uint8_t req, uint16_t val,
		    uint16_t idx, void *data, uint16_t len)
{
	struct usbdevfs_ctrltransfer c = {
		.bRequestType = reqtype,
		.bRequest = req,
		.wValue = val,
		.wIndex = idx,
		.wLength = len,
		.timeout = 2000,
		.data = data,
	};

	return ioctl(fd, USBDEVFS_CONTROL, &c);
}

/* Acha /dev/snd/umpC<card>D0 do card f_midi2 */
static int find_ump_path(char *out, size_t size)
{
	FILE *f;
	char line[512];

	f = fopen("/proc/asound/cards", "r");
	if (f) {
		while (fgets(line, sizeof(line), f)) {
			int card;
			char *p;

			if (!strstr(line, "f_midi2") &&
			    !strstr(line, "MIDI 2.0 Gadget"))
				continue;
			p = line;
			while (*p == ' ' || *p == '\t')
				p++;
			if (sscanf(p, "%d", &card) != 1)
				continue;
			snprintf(out, size, "/dev/snd/umpC%dD0", card);
			if (path_exists(out)) {
				fclose(f);
				return 0;
			}
		}
		fclose(f);
	}

	/* fallback: varre /dev/snd */
	{
		DIR *d = opendir("/dev/snd");
		struct dirent *de;

		if (!d)
			return -1;
		while ((de = readdir(d))) {
			int c, dev;

			if (sscanf(de->d_name, "umpC%dD%d", &c, &dev) == 2) {
				snprintf(out, size, "/dev/snd/%.*s",
					 (int)(size > 10 ? size - 10 : 0),
					 de->d_name);
				closedir(d);
				return 0;
			}
		}
		closedir(d);
	}
	return -1;
}

static int open_ump_wait(void)
{
	char path[256];
	int i, fd;

	for (i = 0; i < 100; i++) {
		if (!find_ump_path(path, sizeof(path))) {
			fd = open(path, O_RDWR | O_NONBLOCK);
			if (fd < 0)
				fd = open(path, O_WRONLY | O_NONBLOCK);
			if (fd >= 0) {
				msg("[+] rawmidi UMP: %s (fd=%d)\n", path, fd);
				return fd;
			}
		}
		usleep(20000);
	}
	return -1;
}

#define WRITE_BYTES	256	/* > FIFO_SIZE (64) to avoid dummy_hcd FIFO completion */

static void *writer_thread(void *arg)
{
	int cpu = (int)(intptr_t)arg;
	uint32_t pkt[WRITE_BYTES / sizeof(uint32_t)];	/* UMP words */
	unsigned int i;

	for (i = 0; i < (sizeof(pkt) / sizeof(pkt[0])); i++)
		pkt[i] = 0x20903c7f;	/* UMP: MIDI 1.0 channel voice */

	pin_cpu(cpu);
	while (!atomic_load_explicit(&stop_flag, memory_order_relaxed)) {
		ssize_t n;

		while (!atomic_load(&stop_flag) &&
		       atomic_load_explicit(&pause_writers,
					    memory_order_acquire))
			sched_yield();
		if (atomic_load(&stop_flag))
			break;

		atomic_fetch_add_explicit(&writers_active, 1,
					  memory_order_seq_cst);
		if (atomic_load_explicit(&pause_writers,
					 memory_order_seq_cst)) {
			atomic_fetch_sub_explicit(&writers_active, 1,
						  memory_order_seq_cst);
			continue;
		}
		n = write(raw_fd, pkt, sizeof(pkt));
		atomic_fetch_sub_explicit(&writers_active, 1,
					  memory_order_seq_cst);

		if (n == (ssize_t)sizeof(pkt)) {
			atomic_fetch_add_explicit(&write_count, 1,
						  memory_order_relaxed);
			continue;
		}
		if (n < 0 &&
		    (errno == ENODEV || errno == EIO || errno == EBADF ||
		     errno == ESHUTDOWN))
			break;
		/* EAGAIN (buffer cheio) ou outro erro transitorio */
		sched_yield();
	}
	return NULL;
}

struct urb_slot {
	struct usbdevfs_urb urb;
	unsigned char buf[URB_BUF_SIZE];
};

static void urb_setup(struct urb_slot *slot, int ep)
{
	memset(&slot->urb, 0, sizeof(slot->urb));
	slot->urb.type = midi_in_type;
	slot->urb.endpoint = ep;
	slot->urb.buffer = slot->buf;
	slot->urb.buffer_length = sizeof(slot->buf);
	slot->urb.usercontext = slot;
}

static void *urb_thread(void *arg)
{
	int cpu = (int)(intptr_t)arg;
	struct urb_slot *slots;
	int i, fd = usb_fd;

	pin_cpu(cpu);
	slots = calloc(N_URBS, sizeof(*slots));
	if (!slots)
		return NULL;

	for (i = 0; i < N_URBS; i++) {
		urb_setup(&slots[i], midi_in_ep);
		if (ioctl(fd, USBDEVFS_SUBMITURB, &slots[i].urb) < 0) {
			msg("[!] submiturb inicial falhou: %s\n",
			    strerror(errno));
			free(slots);
			return NULL;
		}
	}

	while (!atomic_load_explicit(&stop_flag, memory_order_relaxed)) {
		void *reaped = NULL;

		if (ioctl(fd, USBDEVFS_REAPURBNDELAY, &reaped) == 0 &&
		    reaped) {
			struct usbdevfs_urb *u = reaped;
			struct urb_slot *slot = u->usercontext;

			atomic_fetch_add_explicit(&urb_count, 1,
						  memory_order_relaxed);
			urb_setup(slot, midi_in_ep);
			if (ioctl(fd, USBDEVFS_SUBMITURB, &slot->urb) < 0) {
				if (errno == ENODEV || errno == ESHUTDOWN ||
				    errno == EINVAL)
					break;
			}
		} else {
			if (errno == ENODEV || errno == ESHUTDOWN)
				break;
			usleep(50);
		}
	}
	free(slots);
	return NULL;
}

static void stop_signal(int sig)
{
	(void)sig;
	atomic_store(&stop_flag, 1);
}

static void run_threads_and_unbind(int toggles, int pre_unbind_ms)
{
	pthread_t wth[N_WRITERS], uth;
	int i, t;
	int online = (int)sysconf(_SC_NPROCESSORS_ONLN);

	atomic_store(&stop_flag, 0);
	atomic_store(&pause_writers, 0);
	atomic_store(&writers_active, 0);
	atomic_store(&write_count, 0);
	atomic_store(&urb_count, 0);

	for (i = 0; i < N_WRITERS; i++)
		pthread_create(&wth[i], NULL, writer_thread,
			       (void *)(intptr_t)(i % (online > 1 ? online - 1 : 1)));
	pthread_create(&uth, NULL, urb_thread,
		       (void *)(intptr_t)(online > 1 ? online - 1 : 0));

	/* deixa o fluxo ALSA->UMP->usb_ep_queue estabilizar */
	usleep(20000);

	for (t = 0; t < toggles && !atomic_load(&stop_flag); t++) {
		/*
		 * 1) writers/URBs ativos em MIDI2: SET_CONFIGURATION 0 ->
		 *    reset_config() -> f_midi2_disable() concorrente com
		 *    f_midi2_ump_trigger/process_ump_transmit
		 * 2) pausa os writers e espera todos sairem do write() para
		 *    reconfigurar (SET_CONFIGURATION 1 + alt=1) sem cair na
		 *    corrida de set_alt()/MIDI1
		 * 3) retoma os writers
		 */
		usleep(rand() % 500);

		if (usb_ctrl(usb_fd, 0x00, USB_REQ_SET_CONFIGURATION, 0, 0,
			     NULL, 0) < 0) {
			msg("[!] SET_CONFIGURATION 0 falhou: %s\n",
			    strerror(errno));
			break;
		}

		atomic_store(&pause_writers, 1);
		while (atomic_load(&writers_active) > 0)
			sched_yield();

		if (usb_ctrl(usb_fd, 0x00, USB_REQ_SET_CONFIGURATION, 1, 0,
			     NULL, 0) < 0) {
			msg("[!] SET_CONFIGURATION 1 falhou: %s\n",
			    strerror(errno));
		}
		if (usb_ctrl(usb_fd, USB_DIR_OUT | USB_RECIP_INTERFACE,
			     USB_REQ_SET_INTERFACE, 1, midi_if,
			     NULL, 0) < 0) {
			msg("[!] SET_INTERFACE alt=1 falhou: %s\n",
			    strerror(errno));
		}

		atomic_store(&pause_writers, 0);
		if (toggles)
			usleep(rand() % 1000);
	}

	/* unbind com writers/URBs ativos: f_midi2_disable + f_midi2_unbind */
	atomic_store(&pause_writers, 0);
	if (pre_unbind_ms > 0)
		usleep(1000 + rand() % (pre_unbind_ms * 1000));

	write_str(GADGET "/UDC", "\n");

	atomic_store(&stop_flag, 1);
	for (i = 0; i < N_WRITERS; i++)
		pthread_join(wth[i], NULL);
	pthread_join(uth, NULL);
}

int main(int argc, char **argv)
{
	int cycles = argc > 1 ? atoi(argv[1]) : 10;
	int toggles = argc > 2 ? atoi(argv[2]) : 100;
	int pre_unbind_ms = argc > 3 ? atoi(argv[3]) : 20;
	int online = (int)sysconf(_SC_NPROCESSORS_ONLN);
	int c;

	setvbuf(stdout, NULL, _IONBF, 0);
	if (geteuid())
		die("rode como root (configfs + usbfs + /dev/snd)");

	signal(SIGINT, stop_signal);
	signal(SIGTERM, stop_signal);
	srand((unsigned)time(NULL));

	mount_configfs();
	cleanup_gadget();
	if (usb_device_present())
		wait_usb_absent();

	if (find_udc(udc_name, sizeof(udc_name)))
		die("nenhuma UDC em %s", UDC_DIR);
	setup_gadget();

	/* main no ultimo CPU, writers no primeiro */
	pin_cpu(online > 1 ? online - 1 : 0);

	for (c = 0; c < cycles; c++) {
		char devdir[PATH_MAX];
		unsigned char desc[4096];
		int bus, dev, len;

		if (atomic_load(&stop_flag))
			break;

		if (write_str(GADGET "/UDC", udc_name) < 0)
			die("bind UDC: %s", strerror(errno));

		wait_usb_present(devdir, sizeof(devdir));
		wait_configured(devdir);

		bus = read_int_attr(devdir, "busnum");
		dev = read_int_attr(devdir, "devnum");
		usb_fd = open_usbfs(bus, dev);
		if (usb_fd < 0)
			die("open usbfs: %s", strerror(errno));

		len = get_config_desc(usb_fd, desc, sizeof(desc));
		if (len < 0 || parse_midi_desc(desc, len))
			die("parse desc midi2 falhou (len=%d midi_if=%d in_ep=0x%x)",
			    len, midi_if, midi_in_ep);
		msg("[+] if MIDISTREAMING=%d in_ep=0x%02x (%s) desc_len=%d\n",
		    midi_if, midi_in_ep,
		    midi_in_type == USBDEVFS_URB_TYPE_INTERRUPT ?
			    "interrupt" : "bulk", len);

		claim_interface(usb_fd, midi_if);
		if (set_interface(usb_fd, midi_if, 1) < 0)
			die("SET_INTERFACE alt1: %s", strerror(errno));

		raw_fd = open_ump_wait();
		if (raw_fd < 0)
			die("nao achei /dev/snd/umpC*D0 do f_midi2");

		run_threads_and_unbind(toggles, pre_unbind_ms);

		close(raw_fd);
		raw_fd = -1;
		close(usb_fd);
		usb_fd = -1;

		wait_usb_absent();

		msg("[%d/%d] writes=%lu urbs=%lu\n", c + 1, cycles,
		    (unsigned long)atomic_load(&write_count),
		    (unsigned long)atomic_load(&urb_count));
		/* espera o card/node sumir antes do proximo bind */
		{
			char tmp[256];
			int i;

			for (i = 0; i < 100; i++) {
				if (find_ump_path(tmp, sizeof(tmp)))
					break;
				usleep(10000);
			}
		}
	}

	cleanup_gadget();
	msg("[+] fim: %d ciclos, sem crash observado no userspace\n", cycles);
	msg("    cheque: dmesg | grep -iE 'kasan|warning|BUG|f_midi2'\n");
	return 0;
}
```


test_midi1_race.c:
```
#define _GNU_SOURCE
#include <dirent.h>
#include <errno.h>
#include <fcntl.h>
#include <limits.h>
#include <pthread.h>
#include <sched.h>
#include <signal.h>
#include <stdarg.h>
#include <stdatomic.h>
#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/mount.h>
#include <sys/stat.h>
#include <sys/sysmacros.h>
#include <sys/types.h>
#include <time.h>
#include <unistd.h>

#include <linux/usb/ch9.h>
#include <linux/usb/audio.h>
#include <linux/usbdevice_fs.h>

#define CFG_ROOT	"/sys/kernel/config"
#define GADGET_NAME	"midi1_race"
#define GADGET		CFG_ROOT "/usb_gadget/" GADGET_NAME
#define UDC_DIR		"/sys/class/udc"
#define USB_DEVS	"/sys/bus/usb/devices"

#define REPRO_VID	"0525"
#define REPRO_PID	"a4a3"
#define REPRO_VID_CFG	"0x0525"
#define REPRO_PID_CFG	"0xa4a3"

#define N_WRITERS	2
#define N_URBS		8
#define URB_BUF_SIZE	512

static atomic_int stop_flag;
static atomic_int pause_writers;
static atomic_int writers_active;
static atomic_ulong write_count;
static atomic_ulong urb_count;

static int raw_fd = -1;
static int usb_fd = -1;
static int midi_if = -1;
static int midi_in_ep = -1;
static int midi_in_type = -1;	/* USBDEVFS_URB_TYPE_* do IN do alt0 */
static char udc_name[64];

static void msg(const char *fmt, ...)
{
	va_list ap;

	va_start(ap, fmt);
	vfprintf(stderr, fmt, ap);
	va_end(ap);
}

static void die(const char *fmt, ...)
{
	va_list ap;

	va_start(ap, fmt);
	vfprintf(stderr, fmt, ap);
	va_end(ap);
	fputc('\n', stderr);
	exit(1);
}

static void pin_cpu(int cpu)
{
	cpu_set_t set;

	if (cpu < 0)
		return;
	CPU_ZERO(&set);
	CPU_SET(cpu, &set);
	(void)sched_setaffinity(0, sizeof(set), &set);
}

static int write_str(const char *path, const char *str)
{
	size_t len = strlen(str);
	ssize_t n;
	int fd;

	fd = open(path, O_WRONLY);
	if (fd < 0)
		return -1;
	n = write(fd, str, len);
	close(fd);
	return n == (ssize_t)len ? 0 : -1;
}

static int read_str(const char *path, char *buf, size_t size)
{
	ssize_t n;
	int fd;

	fd = open(path, O_RDONLY);
	if (fd < 0)
		return -1;
	n = read(fd, buf, size - 1);
	close(fd);
	if (n < 0)
		return -1;
	buf[n] = 0;
	while (n > 0 && (buf[n - 1] == '\n' || buf[n - 1] == '\r'))
		buf[--n] = 0;
	return 0;
}

static int path_exists(const char *path)
{
	return access(path, F_OK) == 0;
}

static int find_udc(char *out, size_t size)
{
	struct dirent *de;
	char first[64] = "";
	DIR *d;

	d = opendir(UDC_DIR);
	if (!d)
		return -1;

	while ((de = readdir(d))) {
		if (de->d_name[0] == '.')
			continue;
		if (!strncmp(de->d_name, "dummy", 5)) {
			snprintf(out, size, "%.*s", (int)size - 1, de->d_name);
			closedir(d);
			return 0;
		}
		if (!first[0])
			snprintf(first, sizeof(first), "%.*s",
				 (int)sizeof(first) - 1, de->d_name);
	}
	closedir(d);
	if (first[0]) {
		snprintf(out, size, "%s", first);
		return 0;
	}
	return -1;
}

static void mount_configfs(void)
{
	mkdir(CFG_ROOT, 0755);
	if (mount("none", CFG_ROOT, "configfs", 0, NULL) < 0 &&
	    errno != EBUSY)
		die("mount configfs: %s", strerror(errno));
	/* /proc e' usado apenas para achar o card do f_midi2 */
	mkdir("/proc", 0755);
	mount("none", "/proc", "proc", 0, NULL);
}

static void cleanup_gadget(void)
{
	char path[512], sub[800];
	struct dirent *de;
	DIR *d;

	if (!path_exists(GADGET))
		return;

	write_str(GADGET "/UDC", "\n");
	usleep(200000);

	d = opendir(GADGET "/configs");
	if (d) {
		while ((de = readdir(d))) {
			DIR *cd;

			if (de->d_name[0] == '.')
				continue;
			snprintf(path, sizeof(path), "%s/configs/%s",
				 GADGET, de->d_name);
			cd = opendir(path);
			if (cd) {
				struct dirent *e;

				while ((e = readdir(cd))) {
					if (e->d_name[0] == '.')
						continue;
					snprintf(sub, sizeof(sub), "%s/%s",
						 path, e->d_name);
					unlink(sub);
				}
				closedir(cd);
			}
			rmdir(path);
		}
		closedir(d);
	}
	rmdir(GADGET "/configs");

	d = opendir(GADGET "/functions");
	if (d) {
		while ((de = readdir(d))) {
			if (de->d_name[0] == '.')
				continue;
			snprintf(path, sizeof(path), "%s/functions/%s",
				 GADGET, de->d_name);
			rmdir(path);
		}
		closedir(d);
	}
	rmdir(GADGET "/functions");
	rmdir(GADGET);
}

static void setup_gadget(void)
{
	char path[512], target[600];

	if (mkdir(GADGET, 0755) < 0)
		die("mkdir %s: %s", GADGET, strerror(errno));

	write_str(GADGET "/idVendor", REPRO_VID_CFG);
	write_str(GADGET "/idProduct", REPRO_PID_CFG);
	write_str(GADGET "/bcdUSB", "0x0200");
	write_str(GADGET "/bcdDevice", "0x0100");

	if (mkdir(GADGET "/configs/c.1", 0755) < 0)
		die("mkdir configs/c.1: %s", strerror(errno));
	if (mkdir(GADGET "/functions/midi2.usb0", 0755) < 0)
		die("mkdir functions/midi2.usb0: %s", strerror(errno));

	snprintf(path, sizeof(path), "%s/configs/c.1/usb0", GADGET);
	snprintf(target, sizeof(target), "%s/functions/midi2.usb0", GADGET);
	if (symlink(target, path) < 0)
		die("symlink %s: %s", path, strerror(errno));
}

static int find_usb_device(char *out, size_t size)
{
	struct dirent *de;
	DIR *d;

	d = opendir(USB_DEVS);
	if (!d)
		return -1;

	while ((de = readdir(d))) {
		char dir[512], p[600], vid[32], pid[32];

		if (de->d_name[0] == '.')
			continue;
		snprintf(dir, sizeof(dir), "%s/%s", USB_DEVS, de->d_name);
		snprintf(p, sizeof(p), "%s/idVendor", dir);
		if (read_str(p, vid, sizeof(vid)))
			continue;
		snprintf(p, sizeof(p), "%s/idProduct", dir);
		if (read_str(p, pid, sizeof(pid)))
			continue;
		if (strcasecmp(vid, REPRO_VID) || strcasecmp(pid, REPRO_PID))
			continue;
		snprintf(out, size, "%s", dir);
		closedir(d);
		return 0;
	}
	closedir(d);
	return -1;
}

static bool usb_device_present(void)
{
	char dir[PATH_MAX];

	return find_usb_device(dir, sizeof(dir)) == 0;
}

static void wait_usb_present(char *dir, size_t size)
{
	int i;

	for (i = 0; i < 200; i++) {
		if (find_usb_device(dir, size) == 0)
			return;
		usleep(50000);
	}
	die("dispositivo USB %s:%s nao apareceu", REPRO_VID, REPRO_PID);
}

static void wait_usb_absent(void)
{
	int i;

	for (i = 0; i < 200; i++) {
		if (!usb_device_present())
			return;
		usleep(50000);
	}
	die("dispositivo USB nao desapareceu apos o unbind");
}

static int read_int_attr(const char *dir, const char *name)
{
	char path[PATH_MAX + 40], buf[64];
	char *p;
	int val = 0;

	snprintf(path, sizeof(path), "%s/%s", dir, name);
	if (read_str(path, buf, sizeof(buf)))
		return -1;
	for (p = buf; *p >= '0' && *p <= '9'; p++)
		val = val * 10 + (*p - '0');
	return val;
}

static void wait_configured(const char *dir)
{
	char path[PATH_MAX + 40], val[64];
	int i;

	for (i = 0; i < 200; i++) {
		snprintf(path, sizeof(path), "%s/bConfigurationValue", dir);
		if (!read_str(path, val, sizeof(val)) && val[0] &&
		    strcmp(val, "0"))
			return;
		usleep(50000);
	}
	die("dispositivo USB nao foi configurado pelo host");
}

static int open_usbfs(int bus, int dev)
{
	char path[64], dir[64];
	mode_t old;

	snprintf(path, sizeof(path), "/dev/bus/usb/%03d/%03d", bus, dev);
	if (!path_exists(path)) {
		mkdir("/dev/bus/usb", 0755);
		snprintf(dir, sizeof(dir), "/dev/bus/usb/%03d", bus);
		mkdir(dir, 0755);
		old = umask(0);
		mknod(path, S_IFCHR | 0600, makedev(189, bus * 128 + dev));
		umask(old);
	}
	return open(path, O_RDWR);
}

static int get_config_desc(int fd, unsigned char *buf, size_t size)
{
	struct usbdevfs_ctrltransfer ctrl = {
		.bRequestType = USB_DIR_IN | USB_TYPE_STANDARD |
				USB_RECIP_DEVICE,
		.bRequest = USB_REQ_GET_DESCRIPTOR,
		.wValue = USB_DT_CONFIG << 8,
		.wIndex = 0,
		.wLength = size > 4096 ? 4096 : size,
		.timeout = 2000,
		.data = buf,
	};

	memset(buf, 0, size);
	return ioctl(fd, USBDEVFS_CONTROL, &ctrl);
}

static int parse_midi_desc(const unsigned char *b, int len)
{
	int off = 0, cur_if = -1, cur_alt = -1, cur_midi = 0;

	midi_if = -1;
	midi_in_ep = -1;
	midi_in_type = -1;

	while (off + 2 <= len) {
		int dlen = b[off];
		int dtype = b[off + 1];

		if (dlen < 2)
			break;

		if (dtype == USB_DT_INTERFACE) {
			if (off + 9 > len)
				break;
			cur_if = b[off + 2];
			cur_alt = b[off + 3];
			cur_midi = (b[off + 5] == USB_CLASS_AUDIO &&
				    b[off + 6] == USB_SUBCLASS_MIDISTREAMING);
			if (cur_midi && cur_alt == 0)
				midi_if = cur_if;
		} else if (dtype == USB_DT_ENDPOINT && cur_midi && cur_alt == 0) {
			int addr, attr;

			if (off + 7 > len)
				break;
			addr = b[off + 2];
			attr = b[off + 3] & USB_ENDPOINT_XFERTYPE_MASK;
			if ((addr & USB_DIR_IN) && midi_in_ep < 0) {
				if (attr == USB_ENDPOINT_XFER_INT) {
					midi_in_ep = addr;
					midi_in_type = USBDEVFS_URB_TYPE_INTERRUPT;
				} else if (attr == USB_ENDPOINT_XFER_BULK) {
					midi_in_ep = addr;
					midi_in_type = USBDEVFS_URB_TYPE_BULK;
				}
			}
		}
		off += dlen;
	}
	return (midi_if >= 0 && midi_in_ep >= 0) ? 0 : -1;
}

static void claim_interface(int fd, int ifnum)
{
	struct usbdevfs_disconnect_claim dc = {
		.interface = ifnum,
		.flags = 0,
	};
	unsigned int n = ifnum;

	if (!ioctl(fd, USBDEVFS_DISCONNECT_CLAIM, &dc))
		return;
	if (!ioctl(fd, USBDEVFS_CLAIMINTERFACE, &n))
		return;
	die("nao consegui reivindicar a interface %d: %s",
	    ifnum, strerror(errno));
}

static int usb_ctrl(int fd, uint8_t reqtype, uint8_t req, uint16_t val,
		    uint16_t idx, void *data, uint16_t len)
{
	struct usbdevfs_ctrltransfer c = {
		.bRequestType = reqtype,
		.bRequest = req,
		.wValue = val,
		.wIndex = idx,
		.wLength = len,
		.timeout = 2000,
		.data = data,
	};

	return ioctl(fd, USBDEVFS_CONTROL, &c);
}

/* Acha /dev/snd/umpC<card>D0 do card f_midi2 */
static int find_ump_path(char *out, size_t size)
{
	FILE *f;
	char line[512];

	f = fopen("/proc/asound/cards", "r");
	if (f) {
		while (fgets(line, sizeof(line), f)) {
			int card;
			char *p;

			if (!strstr(line, "f_midi2") &&
			    !strstr(line, "MIDI 2.0 Gadget"))
				continue;
			p = line;
			while (*p == ' ' || *p == '\t')
				p++;
			if (sscanf(p, "%d", &card) != 1)
				continue;
			snprintf(out, size, "/dev/snd/umpC%dD0", card);
			if (path_exists(out)) {
				fclose(f);
				return 0;
			}
		}
		fclose(f);
	}

	/* fallback: varre /dev/snd */
	{
		DIR *d = opendir("/dev/snd");
		struct dirent *de;

		if (!d)
			return -1;
		while ((de = readdir(d))) {
			int c, dev;

			if (sscanf(de->d_name, "umpC%dD%d", &c, &dev) == 2) {
				snprintf(out, size, "/dev/snd/%.*s",
					 (int)(size > 10 ? size - 10 : 0),
					 de->d_name);
				closedir(d);
				return 0;
			}
		}
		closedir(d);
	}
	return -1;
}

static int open_ump_wait(void)
{
	char path[256];
	int i, fd;

	for (i = 0; i < 100; i++) {
		if (!find_ump_path(path, sizeof(path))) {
			fd = open(path, O_RDWR | O_NONBLOCK);
			if (fd < 0)
				fd = open(path, O_WRONLY | O_NONBLOCK);
			if (fd >= 0) {
				msg("[+] rawmidi UMP: %s (fd=%d)\n", path, fd);
				return fd;
			}
		}
		usleep(20000);
	}
	return -1;
}

#define WRITE_BYTES	256	/* > FIFO_SIZE (64) to avoid dummy_hcd FIFO completion */

static void *writer_thread(void *arg)
{
	int cpu = (int)(intptr_t)arg;
	uint32_t pkt[WRITE_BYTES / sizeof(uint32_t)];	/* UMP words */
	unsigned int i;

	for (i = 0; i < (sizeof(pkt) / sizeof(pkt[0])); i++)
		pkt[i] = 0x20903c7f;	/* UMP: MIDI 1.0 channel voice */

	pin_cpu(cpu);
	while (!atomic_load_explicit(&stop_flag, memory_order_relaxed)) {
		ssize_t n;

		while (!atomic_load(&stop_flag) &&
		       atomic_load_explicit(&pause_writers,
					    memory_order_acquire))
			sched_yield();
		if (atomic_load(&stop_flag))
			break;

		atomic_fetch_add_explicit(&writers_active, 1,
					  memory_order_seq_cst);
		if (atomic_load_explicit(&pause_writers,
					 memory_order_seq_cst)) {
			atomic_fetch_sub_explicit(&writers_active, 1,
						  memory_order_seq_cst);
			continue;
		}
		n = write(raw_fd, pkt, sizeof(pkt));
		atomic_fetch_sub_explicit(&writers_active, 1,
					  memory_order_seq_cst);

		if (n == (ssize_t)sizeof(pkt)) {
			atomic_fetch_add_explicit(&write_count, 1,
						  memory_order_relaxed);
			continue;
		}
		if (n < 0 &&
		    (errno == ENODEV || errno == EIO || errno == EBADF ||
		     errno == ESHUTDOWN))
			break;
		/* EAGAIN (buffer cheio) ou outro erro transitorio */
		sched_yield();
	}
	return NULL;
}

struct urb_slot {
	struct usbdevfs_urb urb;
	unsigned char buf[URB_BUF_SIZE];
};

static void urb_setup(struct urb_slot *slot, int ep)
{
	memset(&slot->urb, 0, sizeof(slot->urb));
	slot->urb.type = midi_in_type;
	slot->urb.endpoint = ep;
	slot->urb.buffer = slot->buf;
	slot->urb.buffer_length = sizeof(slot->buf);
	slot->urb.usercontext = slot;
}

static void *urb_thread(void *arg)
{
	int cpu = (int)(intptr_t)arg;
	struct urb_slot *slots;
	int i, fd = usb_fd;

	pin_cpu(cpu);
	slots = calloc(N_URBS, sizeof(*slots));
	if (!slots)
		return NULL;

	for (i = 0; i < N_URBS; i++) {
		urb_setup(&slots[i], midi_in_ep);
		if (ioctl(fd, USBDEVFS_SUBMITURB, &slots[i].urb) < 0) {
			msg("[!] submiturb inicial falhou: %s\n",
			    strerror(errno));
			free(slots);
			return NULL;
		}
	}

	while (!atomic_load_explicit(&stop_flag, memory_order_relaxed)) {
		void *reaped = NULL;

		if (ioctl(fd, USBDEVFS_REAPURBNDELAY, &reaped) == 0 &&
		    reaped) {
			struct usbdevfs_urb *u = reaped;
			struct urb_slot *slot = u->usercontext;

			atomic_fetch_add_explicit(&urb_count, 1,
						  memory_order_relaxed);
			urb_setup(slot, midi_in_ep);
			if (ioctl(fd, USBDEVFS_SUBMITURB, &slot->urb) < 0) {
				if (errno == ENODEV || errno == ESHUTDOWN ||
				    errno == EINVAL)
					break;
			}
		} else {
			if (errno == ENODEV || errno == ESHUTDOWN)
				break;
			usleep(50);
		}
	}
	free(slots);
	return NULL;
}

static void stop_signal(int sig)
{
	(void)sig;
	atomic_store(&stop_flag, 1);
}

static void run_threads_and_unbind(int toggles, int pre_unbind_ms)
{
	pthread_t wth[N_WRITERS], uth;
	int i, t;
	int online = (int)sysconf(_SC_NPROCESSORS_ONLN);

	atomic_store(&stop_flag, 0);
	atomic_store(&pause_writers, 0);
	atomic_store(&writers_active, 0);
	atomic_store(&write_count, 0);
	atomic_store(&urb_count, 0);

	for (i = 0; i < N_WRITERS; i++)
		pthread_create(&wth[i], NULL, writer_thread,
			       (void *)(intptr_t)(i % (online > 1 ? online - 1 : 1)));
	pthread_create(&uth, NULL, urb_thread,
		       (void *)(intptr_t)(online > 1 ? online - 1 : 0));

	/* deixa o fluxo ALSA->UMP->usb_ep_queue estabilizar */
	usleep(20000);

	for (t = 0; t < toggles && !atomic_load(&stop_flag); t++) {
		/*
		 * 1) writers/URBs ativos em MIDI1: SET_INTERFACE alt=1 faz
		 *    f_midi2_set_alt(alt=1) -> f_midi2_stop_eps(midi1...)
		 *    -> f_midi2_free_ep_reqs() liberar os req->buf do MIDI1
		 *    concorrente com process_midi1_transmit()
		 * 2) pausa os writers e espera todos sairem do write() antes
		 *    de voltar para alt=0 (reabilita MIDI1)
		 * 3) retoma os writers
		 */
		usleep(rand() % 500);

		if (usb_ctrl(usb_fd, USB_DIR_OUT | USB_RECIP_INTERFACE,
			     USB_REQ_SET_INTERFACE, 1, midi_if,
			     NULL, 0) < 0) {
			msg("[!] SET_INTERFACE alt=1 falhou: %s\n",
			    strerror(errno));
			break;
		}

		atomic_store(&pause_writers, 1);
		while (atomic_load(&writers_active) > 0)
			sched_yield();

		if (usb_ctrl(usb_fd, USB_DIR_OUT | USB_RECIP_INTERFACE,
			     USB_REQ_SET_INTERFACE, 0, midi_if,
			     NULL, 0) < 0) {
			msg("[!] SET_INTERFACE alt=0 falhou: %s\n",
			    strerror(errno));
		}

		atomic_store(&pause_writers, 0);
		if (toggles)
			usleep(rand() % 1000);
	}

	/* unbind com writers/URBs ativos: f_midi2_disable + f_midi2_unbind */
	atomic_store(&pause_writers, 0);
	if (pre_unbind_ms > 0)
		usleep(1000 + rand() % (pre_unbind_ms * 1000));

	write_str(GADGET "/UDC", "\n");

	atomic_store(&stop_flag, 1);
	for (i = 0; i < N_WRITERS; i++)
		pthread_join(wth[i], NULL);
	pthread_join(uth, NULL);
}

int main(int argc, char **argv)
{
	int cycles = argc > 1 ? atoi(argv[1]) : 10;
	int toggles = argc > 2 ? atoi(argv[2]) : 100;
	int pre_unbind_ms = argc > 3 ? atoi(argv[3]) : 20;
	int online = (int)sysconf(_SC_NPROCESSORS_ONLN);
	int c;

	setvbuf(stdout, NULL, _IONBF, 0);
	if (geteuid())
		die("rode como root (configfs + usbfs + /dev/snd)");

	signal(SIGINT, stop_signal);
	signal(SIGTERM, stop_signal);
	srand((unsigned)time(NULL));

	mount_configfs();
	cleanup_gadget();
	if (usb_device_present())
		wait_usb_absent();

	if (find_udc(udc_name, sizeof(udc_name)))
		die("nenhuma UDC em %s", UDC_DIR);
	setup_gadget();

	/* main no ultimo CPU, writers no primeiro */
	pin_cpu(online > 1 ? online - 1 : 0);

	for (c = 0; c < cycles; c++) {
		char devdir[PATH_MAX];
		unsigned char desc[4096];
		int bus, dev, len;

		if (atomic_load(&stop_flag))
			break;

		if (write_str(GADGET "/UDC", udc_name) < 0)
			die("bind UDC: %s", strerror(errno));

		wait_usb_present(devdir, sizeof(devdir));
		wait_configured(devdir);

		bus = read_int_attr(devdir, "busnum");
		dev = read_int_attr(devdir, "devnum");
		usb_fd = open_usbfs(bus, dev);
		if (usb_fd < 0)
			die("open usbfs: %s", strerror(errno));

		len = get_config_desc(usb_fd, desc, sizeof(desc));
		if (len < 0 || parse_midi_desc(desc, len))
			die("parse desc midi1 falhou (len=%d midi_if=%d in_ep=0x%x)",
			    len, midi_if, midi_in_ep);
		msg("[+] if MIDISTREAMING=%d in_ep=0x%02x (%s) desc_len=%d (alt 0 / MIDI1)\n",
		    midi_if, midi_in_ep,
		    midi_in_type == USBDEVFS_URB_TYPE_INTERRUPT ?
			    "interrupt" : "bulk", len);

		claim_interface(usb_fd, midi_if);

		raw_fd = open_ump_wait();
		if (raw_fd < 0)
			die("nao achei /dev/snd/umpC*D0 do f_midi2");

		run_threads_and_unbind(toggles, pre_unbind_ms);

		close(raw_fd);
		raw_fd = -1;
		close(usb_fd);
		usb_fd = -1;

		wait_usb_absent();

		msg("[%d/%d] writes=%lu urbs=%lu\n", c + 1, cycles,
		    (unsigned long)atomic_load(&write_count),
		    (unsigned long)atomic_load(&urb_count));
		/* espera o card/node sumir antes do proximo bind */
		{
			char tmp[256];
			int i;

			for (i = 0; i < 100; i++) {
				if (find_ump_path(tmp, sizeof(tmp)))
					break;
				usleep(10000);
			}
		}
	}

	cleanup_gadget();
	msg("[+] fim: %d ciclos, sem crash observado no userspace\n", cycles);
	msg("    cheque: dmesg | grep -iE 'kasan|warning|BUG|f_midi2'\n");
	return 0;
}
```


In addition on this reproducers, I put a mdelay() inside process_ump_transmit
and process_midi1_transmit:
```
diff --git a/drivers/usb/gadget/function/f_midi2.c b/drivers/usb/gadget/function/f_midi2.c
index b53ccaf57323..7b60cb061c23 100644
--- a/drivers/usb/gadget/function/f_midi2.c
+++ b/drivers/usb/gadget/function/f_midi2.c
@@ -21,6 +21,7 @@
 #include <linux/usb/gadget.h>
 #include <linux/usb/audio.h>
 #include <linux/usb/midi-v2.h>
+#include <linux/delay.h>
 
 #include "u_midi2.h"
 
@@ -795,6 +796,8 @@ static void process_ump_transmit(struct f_midi2_ep *ep)
 		req = get_empty_request(usb_ep);
 		if (!req)
 			break;
+		/* temporary delay */
+		mdelay(300);
 		len = snd_ump_transmit(ep->ump, (u32 *)req->buf,
 				       midi2->info.req_buf_size);
 		if (len <= 0) {
@@ -1075,6 +1078,9 @@ static void process_midi1_transmit(struct f_midi2 *midi2)
 		if (process_midi1_pending_buf(midi2, &req))
 			continue;
 
+		/* temporary delay */
+		mdelay(300);
+
 		len = snd_ump_transmit(ep->ump, &ump, 4);
 		if (len <= 0)
 			break;

```
to helpe me with race reproducer once that the race window is short

> As far as I understand, set_alt() and disable() can run in atomic
> context. If one of them interrupts a transmit on the same CPU, the
> owner cannot run again to release the state. Could this loop then spin
> forever?
Make sense. I forget consider this scenary.

> I wondered if a spinlock with a flag would work, similar to
> transmit_lock in f_midi.c. A rough idea, not compiled or tested:
>	/* new fields in struct f_midi2 */
>	spinlock_t transmit_lock;
>	bool stopped;	/* protected by transmit_lock */
>
>	static void f_midi2_set_stopped(struct f_midi2 *midi2,
>					bool stopped)
>	{
>		guard(spinlock_irqsave)(&midi2->transmit_lock);
>		midi2->stopped = stopped;
>	}
>
>	/* in process_ump_transmit() and process_midi1_transmit() */
>	guard(spinlock_irqsave)(&midi2->transmit_lock);
>	if (midi2->stopped)
>		return;
>	/* existing enabled check and loop follow */
this idea make sense, I did this modifications in my code and work. The race is
not reproducer anymore. I will refine this idea (and the code implementation),
and I will send a v2

Thanks,
guilherme
